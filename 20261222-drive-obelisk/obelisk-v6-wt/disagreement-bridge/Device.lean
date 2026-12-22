import Bound
namespace Anon
open Corner
noncomputable section
set_option autoImplicit false

/-- One arbitrary randomized sign-pair channel for each of the nine settings. -/
structure Device where
  p : Plan
  xy : Axis → Channel
  xx : Axis → Channel
  yy : Axis → Channel

def kernel (w : Device) (j : Axis) (x y : ℝ) :=
  w.p.cross j * out (w.xy j) x y + w.p.left j * out (w.xx j) x x +
  w.p.right j * out (w.yy j) y y

def readBit (w : Device) (a b : ℝ) (t : Atom) :=
  let x := match t.1 with | A | C => a | B | I => b
  let y := match t.1 with | A | I => a | B | C => b
  ∑ k, kernel w k (x*t.2.v k) (y*t.2.v k)

def deviceResponse (w : Device) (a b : ℝ) : Response where
  f := readBit w a b
  L := fun j => w.p.left j * coeff (w.xx j)
  R := fun j => w.p.right j * coeff (w.yy j)
  Cx := fun j => -(w.p.cross j * coeff (w.xy j))
  budget := by
    refine le_trans ?_ w.p.mass.le
    apply Finset.sum_le_sum
    intro i _
    obtain ⟨hc,hl,hr⟩ := w.p.pos i
    rw [abs_neg,abs_mul,abs_mul,abs_mul,abs_of_nonneg hl,abs_of_nonneg hr,abs_of_nonneg hc]
    linarith [mul_le_mul_of_nonneg_left (coeff_bound (w.xx i)) hl,
      mul_le_mul_of_nonneg_left (coeff_bound (w.yy i)) hr,
      mul_le_mul_of_nonneg_left (coeff_bound (w.xy i)) hc]

theorem symmetric_kernel (w : Device) (a b x y : ℝ) (k : Axis) :
    (kernel w k x y + kernel w k (-x) (-y))/2 =
    kernel w k 0 0 + quadAt (deviceResponse w a b) k x y := by
  simp only [kernel,quadAt,deviceResponse]
  linear_combination w.p.cross k * even_response (w.xy k) x y +
    w.p.left k * even_response (w.xx k) x x +
    w.p.right k * even_response (w.yy k) y y

theorem sum_even (w : Device) (a b x y : ℝ) (j : Axis) :
    ((∑ k, kernel w k (x*(axis j).v k) (y*(axis j).v k)) +
      (∑ k, kernel w k (x*(negAxis j).v k) (y*(negAxis j).v k)))/2 =
    (∑ k, kernel w k 0 0) + quadAt (deviceResponse w a b) j x y := by
  rw [← Finset.sum_add_distrib,Finset.sum_div]
  have term (k : Axis) :
      (kernel w k (x*(axis j).v k) (y*(axis j).v k) +
       kernel w k (x*(negAxis j).v k) (y*(negAxis j).v k))/2 =
       kernel w k 0 0 + if k=j then quadAt (deviceResponse w a b) j x y else 0 := by
    by_cases e : k=j
    · subst k
      simpa [axis,negAxis] using symmetric_kernel w a b x y j
    · simp [axis,negAxis,e]
  simp only [term,Finset.sum_add_distrib]
  simp

theorem implements (w : Device) (a b : ℝ) : fits (deviceResponse w a b) a b := by
  intro j
  exact ⟨_,sum_even w a b a a j,sum_even w a b b b j,
    sum_even w a b a b j,sum_even w a b b a j⟩

set_option maxHeartbeats 800000 in
theorem optimal {a b : ℝ} (ha : 0 < a) (hab : a < b) (w : Device)
    (h : Forcing.Recovers (avg (readBit w a b)) (avg inside)) :
    |readBit w a b (I,axis 0) - readBit w a b (A,axis 0)| ≤ (b-a)^2/12 :=
  best ha hab (deviceResponse w a b) (implements w a b) h
end
end Anon
#print axioms Anon.implements
#print axioms Anon.optimal
