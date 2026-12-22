import Clocks

/-! A finite order-comparison experiment with actual two-port matrices.
No connection, displacement, or Jacobi equation in the definitions. -/
namespace CellGeometry
open Forcing.Quantum Real Matrix
noncomputable section

def gate (z : ℂ) : M := !![z,0;0,1]
def evenPart (G A : M) := ((1/2 : ℂ) • (G*A + A*G))
def oddPart (G A : M) := ((1/2 : ℂ) • (G*A - A*G))
def keep (z : ℂ) := (1 + z.re)/2
def readings (z : ℂ) : Balance.Raw := ⟨z.re,-z.im,0⟩

theorem splitWords (G A : M) :
    evenPart G A + oddPart G A = G*A ∧ evenPart G A - oddPart G A = A*G := by
  unfold evenPart oddPart
  constructor <;> module

/-- Swap invariance and agreement on the diagonal suffice for any
additive way of merging two words. -/
theorem forced_even (merge : M → M → M)
    (additive : ∀ a b c d, merge (a+c) (b+d) = merge a b + merge c d)
    (symmetric : ∀ a b, merge a b = merge b a)
    (fixed : ∀ a, merge a a = a) (G A : M) :
    merge (G*A) (A*G) = evenPart G A := by
  have h := additive (G*A) (A*G) (A*G) (G*A)
  rw [add_comm (A*G) (G*A),fixed,symmetric (A*G) (G*A)] at h
  unfold evenPart
  rw [h]
  module

theorem evenX (z : ℂ) : evenPart (gate z) X = ((z+1)/2) • X := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [evenPart,gate,X] <;> ring

theorem evenY (z : ℂ) : evenPart (gate z) Y = ((z+1)/2) • Y := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [evenPart,gate,Y] <;> ring

theorem rotated (z : ℂ) : gate z * X * (gate z)ᴴ = BinarySign.axis (readings z) := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [gate,X,Y,Z,readings,BinarySign.axis,Matrix.mul_apply,Fin.sum_univ_two]

theorem order_norm (z : ℂ) (hz : Complex.normSq z = 1) :
    Complex.normSq ((z+1)/2) = keep z ∧
    Complex.normSq ((z-1)/2) = 1 - keep z := by
  simp [keep,Complex.normSq_apply] at hz ⊢
  constructor <;> linarith

def coefficient (x y : ℝ) := Complex.ofReal x • X + Complex.ofReal y • Y

theorem compare_plane (z : ℂ) (x y : ℝ) :
    evenPart (gate z) (coefficient x y) =
      ((z+1)/2) • coefficient x y := by
  have lin (u : ℂ) (A B : M) :
      evenPart (gate z) (u • A + B) = u • evenPart (gate z) A + evenPart (gate z) B := by
    simp [evenPart,mul_add,add_mul]
    module
  unfold coefficient
  rw [lin,evenX]
  have d : evenPart (gate z) ((y:ℂ) • Y) = (y:ℂ) • evenPart (gate z) Y := by
    simpa [show evenPart (gate z) 0 = 0 by simp [evenPart]] using lin y Y 0
  rw [d,evenY,smul_add,smul_comm (x:ℂ),smul_comm (y:ℂ)]

theorem binary_reading (z : ℂ) :
    1 - 2 * Balance.mismatch Pooled.fair (readings z) Balance.ex = z.re / 3 ∧
    1 - 2 * Balance.mismatch Pooled.fair (readings z) Balance.ey = -z.im / 3 := by
  have hx := Balance.contrast_formula Pooled.fair (readings z) Balance.ex
  have hy := Balance.contrast_formula Pooled.fair (readings z) Balance.ey
  unfold Balance.contrast at hx hy
  simp only [Pooled.fair,Balance.ex,Balance.ey,readings] at hx hy ⊢
  constructor <;> linarith

theorem finite (z : ℂ) (hz : Complex.normSq z = 1) :
    let q := Balance.mismatch Pooled.fair (readings z) Balance.ey
    4 * keep z * (1-keep z) = 9 * (1-2*q)^2 := by
  dsimp only
  rw [(binary_reading z).2]
  simp only [Complex.normSq_apply] at hz
  unfold keep
  linarith

def clock (w s : ℝ) := Complex.exp (-Complex.I * (w*s))
theorem area_match (w s : ℝ) : keep (clock w s) = Focus.area w s := by
  simp [clock,keep,Complex.exp_re,Focus.area,Focus.width]
  rw [show w*s = 2*(w/2*s) by ring,Real.cos_two_mul]
  ring

theorem rate_from_words (w : ℝ) :
    deriv (deriv (fun s => keep (clock w s))) 0 = -w^2/2 := by
  simp_rw [area_match]
  exact Focus.area_second w
theorem order_entropy (w : ℝ) :
    deriv (deriv (fun s => keep (clock w s))) 0 =
      (9*log 2/2) * deriv (deriv (fun s => Reverse.read (Focus.turn w s) Balance.ex)) 0 := by
  rw [rate_from_words,Focus.curvature_bits]
  have hn := (log_pos (by norm_num : (1:ℝ)<2)).ne'
  field_simp

end
end CellGeometry
#print axioms CellGeometry.forced_even
#print axioms CellGeometry.order_entropy
#print axioms CellGeometry.evenX
#print axioms CellGeometry.evenY
#print axioms CellGeometry.rotated
#print axioms CellGeometry.order_norm
#print axioms CellGeometry.compare_plane
#print axioms CellGeometry.finite
#print axioms CellGeometry.rate_from_words
