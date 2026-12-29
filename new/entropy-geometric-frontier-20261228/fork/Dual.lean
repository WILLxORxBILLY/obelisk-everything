import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-! Two Gram readings of the same centred column on aligned meridians. -/
set_option autoImplicit false
noncomputable section
open scoped RealInnerProductSpace
namespace ForkDual
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem gram {u v w : E} {d a b s : ℝ}
    (hw : ⟪w,w⟫ = 1) (hwv : ⟪w,v⟫ = 0) (hwu : ⟪w,u⟫ = s)
    (huv : ⟪u,v⟫ = 0) (h : d^2 + ⟪u,u⟫ + ⟪v,v⟫ = 1)
    (ha : 2*a^2 = 1+d) (hb : 2*a*b = 1) :
    let x := a • w
    let y := b • (u+v)
    2*⟪x,x⟫ = 1+d ∧ 2*⟪x,y⟫ = s ∧ 2*⟪y,y⟫ = 1-d := by
  have hvu : ⟪v,u⟫ = 0 := by rw [real_inner_comm, huv]
  dsimp only
  simp only [real_inner_smul_left, real_inner_smul_right, inner_add_left,
    inner_add_right, hw, hwv, hwu, huv, hvu, mul_one, add_zero, zero_add]
  refine ⟨by linarith, by linear_combination s*hb, ?_⟩
  calc
    _ = 2*b^2*(1-d^2) := by linear_combination 2*b^2*h
    _ = (2*a*b)^2 * (1-d) := by linear_combination -2*b^2*(1-d)*ha
    _ = _ := by rw [hb]; ring

theorem equality {u w : E} {s : ℝ} (hw : ⟪w,w⟫ = 1) (hu : ⟪u,u⟫ = s^2) :
    2*s*(s-⟪w,u⟫) = ⟪u-s • w,u-s • w⟫ := by
  simp only [inner_sub_left, inner_sub_right, real_inner_smul_left,
    real_inner_smul_right, hw, hu, real_inner_comm u w]
  ring

def fid (d s t e p q : ℝ) :=
  ((1+d)*(1+e) + (1-d)*(1-e) + 2*s*p)/4 + t*q/2

theorem det {d s t : ℝ} (h : d^2 + s^2 + t^2 = 1) :
    ((1+d)/2)*((1-d)/2) - (s/2)^2 = t^2/4 := by
  linear_combination -h/4

theorem fidelity (d s t e p q : ℝ) :
    fid d s t e p q = (1 + d*e+s*p+t*q)/2 ∧
    fid d s t e p q = fid d t s e q p := by
  unfold fid
  constructor <;> ring

theorem global_distance {d s t e p q : ℝ}
    (h : d^2+s^2+t^2=1) (k : e^2+p^2+q^2=1) :
    4*(1-fid d s t e p q) = (d-e)^2+(s-p)^2+(t-q)^2 := by
  rw [(fidelity ..).1]
  linear_combination -h-k

theorem angular (d s t e p q a : ℝ) :
    (((1+d)*(1+e)+(1-d)*(1-e)+2*s*p*a)/4 + t*q/2) -
    (((1+d)*(1+e)+(1-d)*(1-e)+2*t*q*a)/4 + s*p/2)
      = (s*p-t*q)*(a-1)/2 := by ring

theorem metric {d s t x y z : ℝ} (h : d^2+s^2+t^2=1)
    (tan : d*x+s*y+t*z=0) :
    (1-d^2)*(x^2+y^2+z^2) = x^2+(t*y-s*z)^2 := by
  linear_combination -(y^2+z^2)*h + (s*y+t*z-d*x)*tan

theorem split (a b c d p : ℝ) :
    (1 - (p*a+(1-p)*c)^2 - (p*b+(1-p)*d)^2) -
    (p*(1-a^2-b^2)+(1-p)*(1-c^2-d^2)) =
    p*(1-p)*((a-c)^2+(b-d)^2) := by ring

theorem midpoint {d s t p q : ℝ} (h : d^2+s^2+t^2=1)
    (k : d^2+p^2+q^2=1) :
    1 - (d^2+((s+p)/2)^2+((t+q)/2)^2) = ((s-p)^2+(t-q)^2)/4 := by
  linear_combination -h/2-k/2

#print axioms gram
#print axioms equality
#print axioms det
#print axioms fidelity
#print axioms global_distance
#print axioms angular
#print axioms metric
#print axioms split
#print axioms midpoint
end ForkDual
