import Action
/-! Report 26. The area of a complete comparison family on one attained cell.
The posterior and the parent law may have different supports. -/
set_option autoImplicit false
namespace ActionTriangle.Area
open ObservableAction Finset
variable {X A Y : Type*} [Fintype X] [Fintype Y] [DecidableEq X]
noncomputable section

omit [Fintype X] in
/-- The full character table satisfies the inverse-mass kernel on a counted cube. -/
theorem cube {I : Type*} [Fintype I]
    (r : X → I → Bool) (hr : Function.Injective r) (x y : X) :
    ∑ u ∈ (univ : Finset I).powerset, character (r x) u * character (r y) u =
       if y = x then (2:ℝ)^Fintype.card I else 0 := by
  rw [indicator]
  by_cases e : y = x
  · simp [e]
  · have ne : r y ≠ r x := fun h => e (hr h)
    simp [e, ne]

/-- Parseval with an arbitrary specified inverse-mass kernel. -/
theorem resolved (S : Finset A) (f : X → A → ℝ) (w p : X → ℝ)
    (h : ∀ x y, ∑ a ∈ S, f x a * f y a = if y = x then w x else 0) :
    ∑ a ∈ S, (∑ x, p x * f x a)^2 = ∑ x, p x ^ 2 * w x := by
  have one (a : A) : (∑ x, p x * f x a)^2 =
      ∑ x, ∑ y, (p x * p y) * (f x a * f y a) := by
    rw [sq,sum_mul]
    apply sum_congr rfl
    intro x _
    rw [mul_sum]
    apply sum_congr rfl
    intro y _
    ring
  simp_rw [one]
  rw [sum_comm]
  apply sum_congr rfl
  intro x _
  rw [sum_comm]
  simp_rw [← mul_sum,h]
  simp [mul_ite,sq]

/-- For mass m on an attained child, its conditional distribution is
p restricted to that cell and divided by m. -/
theorem child (S : Finset A) (f : X → A → ℝ) (p q : X → ℝ) (m : ℝ)
    (h : ∀ x y, ∑ a ∈ S, f x a * f y a = if y = x then (p x)⁻¹ else 0)
    (hp : ∀ x, p x ≠ 0) (hq : ∑ x, q x = 1)
    (cut : ∀ x, q x = 0 ∨ m * q x = p x) :
    m * ∑ a ∈ S, (∑ x, q x * f x a)^2 = 1 := by
  rw [resolved S f (fun x => (p x)⁻¹) q h,mul_sum,← hq]
  apply sum_congr rfl
  intro x _
  rcases cut x with e|e
  · simp [e]
  · calc
      _ = q x * (m * q x * (p x)⁻¹) := by ring
      _ = _ := by rw [e,mul_inv_cancel₀ (hp x),mul_one]

/-- Total change of resolved squared means across any attained refinement. -/
theorem price (S : Finset A) (f : X → A → ℝ) (p : X → ℝ)
    (q : Y → X → ℝ) (m : Y → ℝ)
    (h : ∀ x y, ∑ a ∈ S, f x a * f y a = if y = x then (p x)⁻¹ else 0)
    (hp : ∀ x, p x ≠ 0) (hn : ∑ x, p x = 1)
    (hq : ∀ y, ∑ x, q y x = 1)
    (cut : ∀ y x, q y x = 0 ∨ m y * q y x = p x) :
    (∑ y, m y * ∑ a ∈ S, (∑ x, q y x * f x a)^2)
       - (∑ a ∈ S, (∑ x, p x * f x a)^2) = (Fintype.card Y : ℝ) - 1 := by
  have e (y : Y) := child S f p (q y) (m y) h hp (hq y) (cut y)
  have d := child S f p p 1 h hp hn (fun x => Or.inr (one_mul _))
  rw [one_mul] at d
  simp_rw [e,d]
  simp

#print axioms cube
#print axioms resolved
#print axioms child
#print axioms price
end
end ActionTriangle.Area
