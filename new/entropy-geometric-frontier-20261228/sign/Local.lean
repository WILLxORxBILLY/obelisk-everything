import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
For one nonzero direction d, each of the four entries is a signed
parity total. P0 and Q0 are the two possible values of w at z = 0,
and similarly at z = 1. Primes denote the adjacent record x+d.
-/
set_option autoImplicit false
noncomputable section
namespace SignLocal

structure Block where
  p0 : ℝ
  p1 : ℝ
  q0 : ℝ
  q1 : ℝ

def a (u : Block) := (u.p0 + u.p1)/2
def A (u : Block) := (u.p0 - u.p1)/2
def b (u : Block) := (u.q0 + u.q1)/2
def B (u : Block) := (u.q0 - u.q1)/2

def edge (u v : Block) : Prop :=
  v.p0 + v.q0 = -(u.p0 + u.q0) ∧ v.p1 + v.q1 = -(u.p1 + u.q1) ∧
  v.p0 - v.q0 = u.p1 - u.q1 ∧ v.p1 - v.q1 = u.p0 - u.q0

theorem matching (u v : Block) :
    edge u v ↔ a v = -b u ∧ A v = -A u ∧ b v = -a u ∧ B v = -B u := by
  unfold edge a A b B
  constructor <;> rintro ⟨h1,h2,h3,h4⟩ <;> refine ⟨?_,?_,?_,?_⟩ <;> linarith

def allowed (p q : ℝ) (u : Block) : Prop :=
  |u.p0| ≤ p ∧ |u.p1| ≤ p ∧ |u.q0| ≤ q ∧ |u.q1| ≤ q

theorem both (x y r : ℝ) :
    |x+y| ≤ r ∧ |x-y| ≤ r ↔ |x|+|y| ≤ r := by
  rw [abs_le,abs_le]
  rcases le_total 0 x with hx|hx <;> rcases le_total 0 y with hy|hy
  · rw [abs_of_nonneg hx,abs_of_nonneg hy]
    constructor
    · rintro ⟨⟨_,h⟩,_⟩; exact h
    · intro h; exact ⟨⟨by linarith,h⟩,by constructor <;> linarith⟩
  · rw [abs_of_nonneg hx,abs_of_nonpos hy]
    constructor
    · rintro ⟨_,_,h⟩; linarith
    · intro h; exact ⟨by constructor <;> linarith,by constructor <;> linarith⟩
  · rw [abs_of_nonpos hx,abs_of_nonneg hy]
    constructor
    · rintro ⟨_,h,_⟩; linarith
    · intro h; exact ⟨by constructor <;> linarith,by constructor <;> linarith⟩
  · rw [abs_of_nonpos hx,abs_of_nonpos hy]
    constructor
    · rintro ⟨⟨h,_⟩,_⟩; linarith
    · intro h; exact ⟨by constructor <;> linarith,by constructor <;> linarith⟩

theorem projected {u v : Block} {p q : ℝ} (h : edge u v) :
    allowed p q v ↔ |b u| + |A u| ≤ p ∧ |a u| + |B u| ≤ q := by
  obtain ⟨h1,h2,h3,h4⟩ := (matching _ _).mp h
  have split : allowed p q v ↔ |a v| + |A v| ≤ p ∧ |b v| + |B v| ≤ q := by
    rw [← both,← both, show a v+A v=v.p0 by unfold a A; ring,
        show a v-A v=v.p1 by unfold a A; ring,
        show b v+B v=v.q0 by unfold b B; ring,
        show b v-B v=v.q1 by unfold b B; ring]
    simp only [allowed,and_assoc]
  simpa only [h1,h2,h3,h4,abs_neg] using split

#print axioms matching
#print axioms both
#print axioms projected

end SignLocal
end
