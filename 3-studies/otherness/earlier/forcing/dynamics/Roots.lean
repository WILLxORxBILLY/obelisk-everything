import Subdivision
import Mathlib.LinearAlgebra.Prod

/-! All real-linear square roots of the indicated signed exchange. -/
namespace Obelisk.Dynamics.Split
noncomputable section

def ex : V := (1,0,0)
def ey : V := (0,1,0)
def ez : V := (0,0,1)

theorem expand (f : V →ₗ[ℝ] V) (v : V) :
    f v = v.1 • f ex + v.2.1 • f ey + v.2.2 • f ez := by
  rw [← map_smul, ← map_smul, ← map_smul, ← map_add, ← map_add]
  congr 1
  simp [ex,ey,ez]

/-- The scalar on the fixed axis may be negative. No orientation
assumption, unitarity or inner product is used. -/
theorem root_form (f : V →ₗ[ℝ] V) (root : ∀ v, f (f v) = F v) :
    ∃ e c : ℝ, e^2 = 1 ∧ c^2 = 1/2 ∧ ∀ v, f v = R e c v := by
  have commute (v : V) : f (F v) = F (f v) := by
    rw [← root v,root (f v)]
  have hx := commute ex
  have hy := commute ey
  have hz := commute ez
  rw [show F ex = ex by simp [ex,F]] at hx
  rw [show F ey = ez by simp [ey,ez,F]] at hy
  rw [show F ez = -ey by simp [ey,ez,F], map_neg,hy] at hz
  let e := (f ex).1
  let a := (f ey).2.1
  let b := (f ey).2.2
  have fx : f ex = (e,0,0) := by
    simp only [F,Prod.ext_iff] at hx
    simp [Prod.ext_iff,e]
    constructor <;> linarith
  have fy : f ey = (0,a,b) := by
    simp [F,Prod.ext_iff] at hz
    simp [Prod.ext_iff,a,b]
    linarith
  have fz : f ez = (0,-b,a) := by rw [hy,fy]; rfl
  have form (v : V) :
      f v = (v.1*e, v.2.1*a-v.2.2*b, v.2.1*b+v.2.2*a) := by
    rw [expand f v,fx,fy,fz]
    simp [sub_eq_add_neg]
  have re := root ex
  have ry := root ey
  rw [fx,form] at re
  rw [fy,form] at ry
  simp [F,ex] at re
  simp [F,ey] at ry
  have h : a = b := by
    have h₁ : a*a - b*b = 0 := by linarith
    have h₂ : a*b + b*a = 1 := by linarith
    rcases mul_eq_zero.mp (show (a-b)*(a+b) = 0 by linarith) with eq|eq
    · exact sub_eq_zero.mp eq
    · have bad : (a+b)^2 = 0 := by rw [eq]; norm_num
      nlinarith [sq_nonneg a, sq_nonneg b]
  refine ⟨e,a,by linarith,?_,?_⟩
  · rw [← h] at ry
    linarith
  · intro v
    rw [form,← h]
    simp only [R,Prod.mk.injEq]
    constructor
    · ring
    · constructor <;> ring

theorem any_root_infinite (f : V →ₗ[ℝ] V) (root : ∀ v, f (f v) = F v)
    (n : ℕ) (hn : 0 < n) : (word f)^[n] ≠ id := by
  obtain ⟨e,c,he,hc,hf⟩ := root_form f root
  rw [show (⇑f : V → V) = R e c from funext hf]
  exact infinite_word e c he hc n hn

end
end Obelisk.Dynamics.Split
#print axioms Obelisk.Dynamics.Split.root_form
#print axioms Obelisk.Dynamics.Split.any_root_infinite
