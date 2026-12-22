import Born

/-! No norm condition on an input triple. A batch consists of an unknown
comparison and a nonnegative relative amount of one calibrated comparison.
Only a tie is transported between the two protocols. -/
namespace Balance
open Pooled
noncomputable section

structure Raw where
  x : ℝ
  y : ℝ
  z : ℝ

def dot (s n : Raw) := s.x*n.x + s.y*n.y + s.z*n.z
def mismatch (w : Weights) (s n : Raw) :=
  w.a * other s.x n.x + w.b * other s.y n.y + w.c * other s.z n.z
def contrast (w : Weights) (s n : Raw) := 1 - 2 * mismatch w s n

theorem contrast_formula (w : Weights) (s n : Raw) :
    contrast w s n = w.a*s.x*n.x + w.b*s.y*n.y + w.c*s.z*n.z := by
  unfold contrast mismatch other
  linear_combination -w.total

/-- d is the contrast in agreement versus disagreement. p is the chance
of acceptance in the separate direct experiment. The standard comparisons
have contrast b*c and acceptance bias b, for b = ±1. -/
def ties (c d p : ℝ) : Prop :=
  ∀ b t : ℝ, (b = 1 ∨ b = -1) → 0 ≤ t →
    d + t * (b*c) = 0 → (2*p - 1) + t*b = 0

theorem ties_iff {c d p : ℝ} (hc : 0 < c) : ties c d p ↔ d = c*(2*p-1) := by
  constructor
  · intro h
    rcases le_total 0 d with hd|hd
    · have a := h (-1) (d/c) (.inr rfl) (div_nonneg hd hc.le) (by field_simp; ring)
      field_simp at a
      linarith
    · have a := h 1 (-d/c) (.inl rfl) (div_nonneg (neg_nonneg.mpr hd) hc.le)
        (by field_simp; ring)
      field_simp at a
      linarith
  · intro h b t _ _ e
    apply (mul_eq_zero.mp (show c * (2*p - 1 + t*b) = 0 by nlinarith [e])).resolve_left hc.ne'

def ex : Raw := ⟨1,0,0⟩
def ey : Raw := ⟨0,1,0⟩
def ez : Raw := ⟨0,0,1⟩
def law (w : Weights) (s n : Raw) (p : ℝ) := ties w.c (contrast w s n) p

/-- Three certain comparisons against themselves force the weights,
including the exclusion of every zero-weight solution. -/
theorem calibration (w : Weights) :
    law w ex ex 1 ∧ law w ey ey 1 ∧ law w ez ez 1 ↔ w = fair := by
  simp only [law,contrast_formula,ex,ey,ez,mul_one,mul_zero,zero_add,add_zero]
  constructor
  · rintro ⟨a,b,c⟩
    have pos : 0 < w.c := by
      by_contra! h
      have e := c 1 0 (.inl rfl) le_rfl (by linarith [w.hc])
      linarith
    rw [ties_iff pos] at a b
    have t := w.total
    have ha : w.a = 1/3 := by linarith
    have hb : w.b = 1/3 := by linarith
    have hc : w.c = 1/3 := by linarith
    cases w
    simp only at ha hb hc
    simp [fair,ha,hb,hc]
  · rintro rfl
    have pos : 0 < fair.c := by norm_num [fair]
    simp only [ties_iff pos]
    norm_num [fair]

theorem born_iff (s n : Raw) (p : ℝ) :
    law fair s n p ↔ p = (1 + dot s n)/2 := by
  unfold law
  rw [ties_iff (by norm_num [fair]), contrast_formula]
  simp only [fair,dot]
  constructor <;> intro e <;> linarith

theorem sharp_length (n : Raw) : law fair n n 1 ↔ dot n n = 1 := by
  rw [born_iff]
  constructor <;> intro e <;> linarith

theorem bound (s n : Raw) (p : ℝ) (hp : 0 ≤ p ∧ p ≤ 1) (h : law fair s n p) :
    -1 ≤ dot s n ∧ dot s n ≤ 1 := by
  rw [born_iff] at h
  constructor <;> linarith [hp.1,hp.2]

def raw (s : Ball) : Raw := ⟨s.x,s.y,s.z⟩
theorem matrix (s n : Ball) (p : ℝ) (h : law fair (raw s) (raw n) p) :
    (p : ℂ) = (rho s * rho n).trace := by
  rw [born_iff] at h
  rw [FromOtherness.trace_rule, h]
  simp only [dot,raw]
  push_cast
  ring
end
end Balance
#print axioms Balance.ties_iff
#print axioms Balance.calibration
#print axioms Balance.born_iff
#print axioms Balance.sharp_length
#print axioms Balance.bound
#print axioms Balance.matrix
