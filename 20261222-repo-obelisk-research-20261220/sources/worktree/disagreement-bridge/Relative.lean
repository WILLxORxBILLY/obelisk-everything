import Calibrated

/-!
The exact pooled comparison of two independent preparations polarizes
the determinant. Self-comparisons and cross-comparisons play different
roles. On a triple the entire comparison table can miss the orientation.
-/

namespace DisagreementBridge.Relative
open Pooled ObeliskV6.Analysis.Information.BlochBall
open scoped Matrix
noncomputable section

abbrev q := comparePair fair
def form (s : Ball) := state4 s.x s.y s.z

theorem polar (s t : Ball) :
    2 * lor4 (form s) (form t) = 3 * q s t - 1 := by
  unfold form state4 lor4
  unfold q
  linear_combination (overlap s t) / 2

theorem determinant_pencil (s t : Ball) :
    (rho s + rho t).det - (rho s).det - (rho t).det =
      ((3 * q s t - 1 : ℝ) : ℂ) := by
  rw [← polar]
  simp [Matrix.det_fin_two, rho, lor4, form, state4]
  ring_nf
  rw [Complex.I_sq]
  ring

theorem trace_overlap (s t : Ball) :
    1 - (rho s * rho t).trace = ((3 * q s t - 1 : ℝ) : ℂ) := by
  rw [← determinant_pencil]
  simp [Matrix.det_fin_two, rho, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_two]
  ring

theorem squared_distance (s t : Ball) :
    (s.x - t.x)^2 + (s.y - t.y)^2 + (s.z - t.z)^2 =
      6 * (2 * q s t - q s s - q t t) := by
  unfold q
  linear_combination -(overlap s s) - (overlap t t) + 2 * (overlap s t)

/-- This is the repository's pencil expression. Its distance interpretation
is for interior states. -/
theorem hilbert_pencil (s t : Ball) :
    hilbert4 (form s) (form t) =
      hilb ((3 * q s t - 1) / 2) ((3 * q s s - 1) / 2) ((3 * q t t - 1) / 2) := by
  have h : lor4 (form s) (form t) = (3 * q s t - 1) / 2 := by linarith [polar s t]
  unfold hilbert4
  rw [h]
  unfold form
  rw [determinant, determinant]
  rfl

def centre : Ball := ⟨0,0,0,0,by norm_num,by norm_num,by norm_num⟩
def ex : Ball := ⟨1,0,0,1,by norm_num,le_rfl,by norm_num⟩
def ey : Ball := ⟨0,1,0,1,by norm_num,le_rfl,by norm_num⟩
def ez : Ball := ⟨0,0,1,1,by norm_num,le_rfl,by norm_num⟩

/-- The cross reading alone does not give the two radii or distance. -/
theorem cross_alone :
    q centre centre = q ex ey ∧ q centre centre ≠ q ex ex ∧
    q centre centre ≠ q ey ey := by
  norm_num [q, comparePair, fair, other, centre, ex, ey]

/-- The two self readings alone do not give the cross reading. -/
theorem self_alone :
    q ex ex = q ey ey ∧ q ex ex ≠ q ex ey := by
  norm_num [q, comparePair, fair, other, ex, ey]

def mirror (s : Ball) : Ball := ⟨s.x,-s.y,s.z,s.r,s.lo,s.hi,by simpa using s.norm⟩

theorem mirror_table (s t : Ball) : q (mirror s) (mirror t) = q s t := by
  unfold q
  have h := overlap (mirror s) (mirror t)
  simp only [mirror, neg_mul_neg] at h ⊢
  linarith [overlap s t]

def handed (s t u : Ball) := 4 * (rho s * rho t * rho u).trace.im

theorem triple (s t u : Ball) :
    handed s t u =
      s.x * (t.y * u.z - t.z * u.y) +
      s.y * (t.z * u.x - t.x * u.z) +
      s.z * (t.x * u.y - t.y * u.x) := by
  simp [handed, rho, Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_two,
    Complex.mul_re, Complex.mul_im]
  ring

/-- Pairwise data determine the magnitude of the orientation. -/
theorem gram_square (s t u : Ball) :
    let g := fun a b : Ball => 3 - 6 * q a b
    handed s t u ^ 2 =
      g s s * g t t * g u u + 2 * g s t * g t u * g u s -
      g s s * g t u ^ 2 - g t t * g u s ^ 2 - g u u * g s t ^ 2 := by
  simp only [q, overlap, triple]
  ring

theorem mirror_sign (s t u : Ball) :
    handed (mirror s) (mirror t) (mirror u) = -handed s t u := by
  rw [triple, triple]
  simp only [mirror]
  ring

theorem opposite_triples :
    handed ex ey ez = 1 ∧ handed (mirror ex) (mirror ey) (mirror ez) = -1 := by
  rw [mirror_sign, triple]
  norm_num [ex,ey,ez]

/-- There is no common unitary carrying the three positive axes to the
reflected triple, despite equality of all their pair readings. -/
theorem no_common_unitary :
    ¬ ∃ U : Forcing.Quantum.M, Uᴴ * U = 1 ∧
        U * rho ex * Uᴴ = rho (mirror ex) ∧
        U * rho ey * Uᴴ = rho (mirror ey) ∧
        U * rho ez * Uᴴ = rho (mirror ez) := by
  rintro ⟨U, hu, hx, hy, hz⟩
  have e : handed (mirror ex) (mirror ey) (mirror ez) = handed ex ey ez := by
    unfold handed
    rw [← hx, ← hy, ← hz]
    simp only [Matrix.mul_assoc]
    rw [Matrix.trace_mul_comm U]
    have cancel (A : Forcing.Quantum.M) : Uᴴ * (U * A) = A := by
      rw [← Matrix.mul_assoc, hu, Matrix.one_mul]
    simp only [Matrix.mul_assoc, hu, Matrix.mul_one, cancel]
  rw [opposite_triples.2, opposite_triples.1] at e
  norm_num at e

end
end DisagreementBridge.Relative

open DisagreementBridge.Relative
#print axioms polar
#print axioms determinant_pencil
#print axioms trace_overlap
#print axioms squared_distance
#print axioms hilbert_pencil
#print axioms cross_alone
#print axioms self_alone
#print axioms mirror_table
#print axioms triple
#print axioms gram_square
#print axioms mirror_sign
#print axioms opposite_triples
#print axioms no_common_unitary
