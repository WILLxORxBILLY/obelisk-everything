/-! # A helper is a port. Lean 4.15.0 core, no Mathlib.
A port is a direction (u, v), not (0, 0) (`.obl` word 02). Two ports are the same direction when the bracket u₁v₂ − v₁u₂ is 0.
The record of a port (step 9, one reply): t = u² + v², x = 2uv, z = u² − v². -/
set_option autoImplicit false
namespace PortNotHelper
def br (p q : Int × Int) : Int := p.1 * q.2 - p.2 * q.1
def rec3 (p : Int × Int) : Int × Int × Int := (p.1 * p.1 + p.2 * p.2, 2 * (p.1 * p.2), p.1 * p.1 - p.2 * p.2)
theorem sq_add (a b : Int) : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by
  have h1 := Int.add_mul a b (a + b); have h2 := Int.mul_add a a b; have h3 := Int.mul_add b a b; have h4 := Int.mul_comm a b; omega
theorem sq_sub (a b : Int) : (a - b) * (a - b) = a * a - 2 * (a * b) + b * b := by
  have h1 := Int.sub_mul a b (a - b); have h2 := Int.mul_sub a a b; have h3 := Int.mul_sub b a b; have h4 := Int.mul_comm a b; omega
/-- **The share of "other on every question" (step 80) is the bracket squared**: t t' − x x' − z z' = 2 [p, w]². So it asks "is w other than
the port p?", and it is 0 exactly when w is that port. This is the boundary form of two lines that meet at p. -/
theorem other_is_the_bracket (p w : Int × Int) :
    (rec3 p).1 * (rec3 w).1 - (rec3 p).2.1 * (rec3 w).2.1 - (rec3 p).2.2 * (rec3 w).2.2 = 2 * (br p w * br p w) := by
  obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := w
  simp only [rec3, br]
  rw [sq_sub (a * d) (b * c)]
  have m : ∀ p q r s : Int, (p * q) * (r * s) = (p * r) * (q * s) := fun p q r s => by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  have e1 : (a * d) * (a * d) = (a * a) * (d * d) := m a d a d
  have e2 : (b * c) * (b * c) = (b * b) * (c * c) := m b c b c
  have e3 : (a * d) * (b * c) = (a * b) * (c * d) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  have e4 : 2 * (a * b) * (2 * (c * d)) = 4 * ((a * b) * (c * d)) := by rw [Int.mul_assoc, Int.mul_left_comm (a * b) 2]; omega
  have e5 : (a * a + b * b) * (c * c + d * d) = (a * a) * (c * c) + (a * a) * (d * d) + ((b * b) * (c * c) + (b * b) * (d * d)) := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add]
  have e6 : (a * a - b * b) * (c * c - d * d) = (a * a) * (c * c) - (a * a) * (d * d) - ((b * b) * (c * c) - (b * b) * (d * d)) := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub]
  rw [e1, e2, e3, e4, e5, e6]; omega
/-- Harmonic conjugation in the ports a and b (v6 C8): α a + β b goes to α a − β b. -/
def conj (a b : Int × Int) (α β : Int) : Int × Int := (α * a.1 - β * b.1, α * a.2 - β * b.2)
def comb (a b : Int × Int) (α β : Int) : Int × Int := (α * a.1 + β * b.1, α * a.2 + β * b.2)
/-- **Three ports make the fourth kind.** (1, 0) = (1, 1) − (0, 1). Its conjugate in the line through (1, 1) and (0, 1) is (1, 2). -/
theorem three_ports_give_one_two : comb (1, 1) (0, 1) 1 (-1) = (1, 0) ∧ conj (1, 1) (0, 1) 1 (-1) = (1, 2) ∧ rec3 (1, 2) = (5, 4, -3) := by decide
/-- A line of one word (ports (1,0),(0,1) for Z; (1,1),(1,−1) for X) only moves the four word ports among themselves. So words alone stay. -/
theorem word_lines_stay : conj (1, 0) (0, 1) 1 1 = (1, -1) ∧ conj (1, 0) (0, 1) 1 (-1) = (1, 1) ∧
    comb (1, 1) (1, -1) 1 1 = (2, 0) ∧ conj (1, 1) (1, -1) 1 1 = (0, 2) := by decide
/-- **What the bare register cannot see.** By twos, (1, 2) is the same as (1, 0). -/
theorem by_twos_it_is_a_word : ((1 : Int) % 2, (2 : Int) % 2) = ((1 : Int) % 2, (0 : Int) % 2) ∧ br (1, 2) (1, 0) ≠ 0 := by decide
end PortNotHelper
#print axioms PortNotHelper.other_is_the_bracket
#print axioms PortNotHelper.three_ports_give_one_two
