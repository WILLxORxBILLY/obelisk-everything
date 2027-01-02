import Std

namespace Gauge
abbrev Pt := Rat × Rat

def n : List Pt → Rat
| [] => 0
| _ :: l => n l + 1

def sx : List Pt → Rat
| [] => 0
| p :: l => sx l + p.1

def sy : List Pt → Rat
| [] => 0
| p :: l => sy l + p.2

def energy (w a b : Rat) : List Pt → Rat
| [] => 0
| p :: l => energy w a b l + (w*p.1 - a)^2 + (w*p.2 - b)^2

theorem expand (w a b : Rat) (l : List Pt)
    (unit : ∀ p ∈ l, p.1^2 + p.2^2 = 1) :
    energy w a b l = (w^2 + a^2 + b^2)*n l - 2*w*(a*sx l + b*sy l) := by
  induction l with
  | nil => simp [n, sx, sy, energy] <;> grind
  | cons p l ih =>
    simp only [List.forall_mem_cons] at unit
    have h := ih unit.2
    have h₁ := unit.1
    simp only [n, sx, sy, energy]
    grind

theorem variance (l : List Pt) (unit : ∀ p ∈ l, p.1^2 + p.2^2 = 1) :
    energy (n l) (sx l) (sy l) l = n l * ((n l)^2 - (sx l)^2 - (sy l)^2) := by
  rw [expand _ _ _ _ unit]
  grind

theorem square (t : Rat) : 0 ≤ t^2 := by
  by_cases h : 0 ≤ t
  · have e := Rat.mul_nonneg h h
    exact (show t*t=t^2 by grind) ▸ e
  · have g : 0 ≤ -t := by grind
    have e := Rat.mul_nonneg g g
    exact (show (-t)*(-t) = t^2 by grind) ▸ e

theorem energy_nonnegative (w a b : Rat) (l : List Pt) :
    0 ≤ energy w a b l := by
  induction l with
  | nil => simp [energy]
  | cons p l ih =>
    rw [energy]
    have X := square (w*p.1 - a)
    have Y := square (w*p.2 - b)
    grind

theorem sqZero (t : Rat) (h : t^2 = 0) : t = 0 := by grind

theorem zero (w a b : Rat) (l : List Pt) (e : energy w a b l = 0) :
    ∀ p ∈ l, w*p.1 = a ∧ w*p.2 = b := by
  induction l with
  | nil => simp
  | cons p l ih =>
    rw [energy] at e
    have h := energy_nonnegative w a b l
    have X := square (w*p.1 - a)
    have Y := square (w*p.2 - b)
    simp only [List.forall_mem_cons]
    have e₀ : energy w a b l = 0 := by grind
    have X0 := sqZero (w*p.1 - a) (by grind)
    have Y0 := sqZero (w*p.2 - b) (by grind)
    exact ⟨by grind, ih e₀⟩

theorem concentrated (l : List Pt) (unit : ∀ p ∈ l, p.1^2 + p.2^2 = 1)
    (e : (n l)^2 - (sx l)^2 - (sy l)^2 = 0) :
    ∀ p ∈ l, (n l)*p.1 = sx l ∧ (n l)*p.2 = sy l := by
  apply zero
  rw [variance l unit, e]
  simp

theorem parseval4 (a b c d : Rat) :
    (a+b+c+d)^2 + (a+b-c-d)^2 + (a-b+c-d)^2 + (a-b-c+d)^2 =
    4*(a^2+b^2+c^2+d^2) := by grind

#print axioms variance
#print axioms energy_nonnegative
#print axioms zero
#print axioms concentrated
#print axioms parseval4
end Gauge

namespace Gauge
theorem shortcut (u v c y : Rat) :
    let T := u^2 + v^2
    let R := u^2 + c*v^2
    let R' := v^2 + c*u^2
    let W := u^2*y^2+v^2*y^2
    T^2 - (R+R'-T)^2 - W*T = T^2*(1-c^2-y^2) := by
  dsimp
  grind
#print axioms shortcut
end Gauge
