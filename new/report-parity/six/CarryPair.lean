import Mathlib

/-!
A conditional comparison of group lifts under two exact return equations.
Neither a central extension nor a sign is assumed.
-/
set_option autoImplicit false
namespace CarryPair
variable {G : Type*} [Group G] {x y z : G}

/-- Write t = x². The two specified returns force common squares,
commutation of t with this pair, and the twisted exchange law. -/
theorem carry (hx : x*y*x = y) (hy : y*x*y = x) :
    y^2 = x^2 ∧ (x*y)^2 = x^2 ∧ (x^2)^2 = 1 ∧
    Commute (x^2) x ∧ Commute (x^2) y ∧ x*y = x^2*(y*x) := by
  have equal : y^2 = x^2 := by
    calc
      y^2 = (x*y*x)*y := by rw [hx,pow_two]
      _ = x*(y*x*y) := by simp only [mul_assoc]
      _ = x^2 := by rw [hy,pow_two]
  have prod : (x*y)^2 = x^2 := by
    rw [pow_two,← mul_assoc,hx,← pow_two,equal]
  have tx : Commute (x^2) x := (Commute.refl x).pow_left 2
  have ty : Commute (x^2) y := by
    rw [← equal]
    exact (Commute.refl y).pow_left 2
  have order : (x^2)^2 = 1 := by
    apply mul_left_cancel (a := y)
    calc
      y*(x^2)^2 = x^2*y*x^2 := by rw [ty.eq,mul_assoc,← pow_two]
      _ = x*(x*y*x)*x := by simp only [pow_two,mul_assoc]
      _ = y*1 := by rw [hx,hx,mul_one]
  refine ⟨equal,prod,order,tx,ty,?_⟩
  rw [pow_two,mul_assoc x x,← mul_assoc x y x,hx]

/-- Equal squares on two commuting factors and their product collapse
that square to the identity. -/
theorem commuting_collapse (hz : Commute x z) (eq : z^2 = x^2)
    (prod : (x*z)^2 = x^2) : x^2 = 1 := by
  rw [hz.mul_pow,eq] at prod
  exact mul_left_cancel (prod.trans (mul_one (x^2)).symm)

#print axioms carry
#print axioms commuting_collapse
end CarryPair
