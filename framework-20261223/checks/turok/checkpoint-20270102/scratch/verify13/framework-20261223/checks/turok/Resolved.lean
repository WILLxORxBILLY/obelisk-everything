import Constraint
/-! # If ghosts can be told apart, ghost parity must be exact

`G` is a length with `G² = 1`. `(1+G)/2` and `(1-G)/2` ask "is the length positive?" and "is it negative?".
If the family of processes contains `G`, that is, if a detector can tell the two apart, then any process that
turns a normal state into a ghost state gives a negative probability. -/
open Matrix
open scoped ComplexConjugate ComplexOrder
namespace GhostParity
variable {n : Type*} [Fintype n] [DecidableEq n]

/-- The part of `A` that starts normal and ends as a ghost. -/
noncomputable def toGhost (G A : Matrix n n ℂ) : Matrix n n ℂ := ((1 / 2 : ℂ) • (1 - G)) * A * ((1 / 2 : ℂ) • (1 + G))

theorem toGhost_negative {G A : Matrix n n ℂ} (hG : G.IsHermitian) (h2 : G * G = 1) (hA : toGhost G A ≠ 0) :
    Prob G (toGhost G A) < 0 := by
  set X := toGhost G A with hX
  have m1 : G * (1 - G) = -(1 - G) := by rw [Matrix.mul_sub, h2, Matrix.mul_one, neg_sub]
  have m2 : (1 + G) * G = 1 + G := by rw [Matrix.add_mul, h2, Matrix.one_mul, add_comm]
  have l : G * X = -X := by
    have e : G * ((1 / 2 : ℂ) • (1 - G)) = -((1 / 2 : ℂ) • (1 - G)) := by rw [Matrix.mul_smul, m1, smul_neg]
    rw [hX, toGhost, ← Matrix.mul_assoc, ← Matrix.mul_assoc, e, Matrix.neg_mul, Matrix.neg_mul]
  have r : X * G = X := by
    have e : ((1 / 2 : ℂ) • (1 + G)) * G = (1 / 2 : ℂ) • (1 + G) := by rw [Matrix.smul_mul, m2]
    rw [hX, toGhost, Matrix.mul_assoc, e]
  have r' : G * Xᴴ = Xᴴ := by
    have := congrArg conjTranspose r
    rwa [conjTranspose_mul, hG.eq] at this
  have inv : G⁻¹ = G := Matrix.inv_eq_left_inv h2
  have e : dag G X * X = -(Xᴴ * X) := by
    rw [dag, inv, r', Matrix.mul_assoc, l, Matrix.mul_neg]
  have p : 0 < trace (Xᴴ * X) := by
    refine lt_of_le_of_ne (Matrix.posSemidef_conjTranspose_mul_self X).trace_nonneg (fun h => hA ?_)
    exact Matrix.trace_conjTranspose_mul_self_eq_zero_iff.1 h.symm
  rw [Prob, e, trace_neg, Complex.neg_re]
  have := (Complex.lt_def.1 p).1
  simpa using this

/-- **Resolved ghosts need exact parity.** If a family of processes contains `G` and has no negative
probability, then no process in it turns a normal state into a ghost state. -/
theorem resolved_ghosts_need_exact_parity {G : Matrix n n ℂ} (hG : G.IsHermitian) (h2 : G * G = 1)
    (S : Subalgebra ℂ (Matrix n n ℂ)) (hGS : G ∈ S) (hpos : ∀ A ∈ S, 0 ≤ Prob G A) :
    ∀ A ∈ S, toGhost G A = 0 := by
  intro A hA
  by_contra hne
  refine absurd (hpos _ ?_) (not_le.2 (toGhost_negative hG h2 hne))
  exact S.mul_mem (S.mul_mem (S.smul_mem (S.sub_mem S.one_mem hGS) _) hA) (S.smul_mem (S.add_mem S.one_mem hGS) _)
end GhostParity
#print axioms GhostParity.resolved_ghosts_need_exact_parity
