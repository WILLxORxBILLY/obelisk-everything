import Std

/-! Exact, finite part of HIGHER.md. The Künneth decomposition remains a written argument. -/
namespace Higher
abbrev Q := BitVec 3

/-- i^x j^y z^s is coded by x + 2y + 4s. -/
def m (i j : Nat) (g h k : Q) : Int :=
  if g.getLsbD i && h.getLsbD i && k.getLsbD j then 1 else 0

def pair (f : Q → Q → Q → Int) : Int :=
  -f 1 1 2 + f 1 2 1 - f 1 2 2 - f 1 3 2 - f 1 4 2 -
   f 1 5 2 - f 1 6 2 + f 2 1 2 + f 2 3 1

theorem mixedMatrix :
    pair (m 0 0) = 0 ∧ pair (m 0 1) = -3 ∧
    pair (m 1 0) = 1 ∧ pair (m 1 1) = 0 := by decide

/-- With odd first-axis and trivial second-axis reading, symmetric mixed coefficients
    cannot make the diagonal reading trivial. Integer representatives are unrestricted. -/
theorem obstruction (a b c d r s : Int) (exchange : b % 2 = c % 2)
    (first : r % 2 = 1) (second : s % 2 = 0) :
    (r + s + a * pair (m 0 0) + b * pair (m 0 1) +
     c * pair (m 1 0) + d * pair (m 1 1)) % 2 = 1 := by
  obtain ⟨h1, h2, h3, h4⟩ := mixedMatrix
  rw [h1, h2, h3, h4]
  omega

variable {G X : Type} (op : G → G → G) (act : X → G → X)

def delta (J : X → G → G → Int) (x : X) (a b c : G) : Int :=
  J (act x a) b c - J x (op a b) c + J x a (op b c) - J x a b

/-- Any moving junction gives an exact pentagon on its action groupoid.
    This identity also holds after reducing integer numerators modulo any denominator. -/
theorem pentagon (assoc : ∀ a b c, op (op a b) c = op a (op b c))
    (right : ∀ x a b, act (act x a) b = act x (op a b))
    (J : X → G → G → Int) (x : X) (a b c d : G) :
    delta op act J (act x a) b c d - delta op act J x (op a b) c d +
    delta op act J x a (op b c) d - delta op act J x a b (op c d) +
    delta op act J x a b c = 0 := by
  simp only [delta, assoc, right]
  omega

#print axioms mixedMatrix
#print axioms obstruction
#print axioms pentagon
end Higher
