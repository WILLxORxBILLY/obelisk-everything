import Mathlib.Tactic.Ring
namespace Compression
abbrev V := ℚ × ℚ × ℚ
-- Order of the responses is 10, 11, 01. The first and last operators
-- are twice the active pair idempotents. E keeps the common positive event.
def P (s : ℚ) (x : V) : V := (x.1 + s*x.2.1, s*x.1+x.2.1, 0)
def Q (t : ℚ) (x : V) : V := (0,x.2.1+t*x.2.2, t*x.2.1+x.2.2)
def E (x : V) : V := (0,x.2.1,0)
def twice (x : V) : V := (2*x.1,2*x.2.1,2*x.2.2)
theorem twiceP (x : V) : P 1 (P 1 x) = twice (P 1 x) ∧ P (-1) (P (-1) x) = twice (P (-1) x) := by
  simp only [P,twice,Prod.mk.injEq]; constructor <;> refine ⟨?_,?_,?_⟩ <;> ring
theorem twiceQ (x : V) : Q 1 (Q 1 x) = twice (Q 1 x) ∧ Q (-1) (Q (-1) x) = twice (Q (-1) x) := by
  simp only [Q,twice,Prod.mk.injEq]; constructor <;> refine ⟨?_,?_,?_⟩ <;> ring
theorem common (x : V) : E (E x) = E x := rfl
theorem half (x : V) (s : ℚ) (h : s = 1 ∨ s = -1) :
    P s (E (P s x)) = P s x ∧ E (P s (E x)) = E x := by
  rcases h with rfl|rfl <;> simp only [P,E,Prod.mk.injEq] <;> constructor <;> refine ⟨?_,?_,?_⟩ <;> first | trivial | ring
theorem quarter (x : V) (s t : ℚ) (h : s = 1 ∨ s = -1) :
    P s (Q t (P s x)) = P s x := by
  rcases h with rfl|rfl <;> simp only [P,Q,Prod.mk.injEq] <;> refine ⟨?_,?_,?_⟩ <;> first | trivial | ring
-- Orbit constancy, input-exchange invariance and preservation of constant
-- functions imply the average without assuming a matrix or inner product.
theorem average (f : ℚ → ℚ → ℚ)
    (add : ∀ x y z w, f (x+z) (y+w) = f x y + f z w)
    (sym : ∀ x y, f x y = f y x)
    (preserve : ∀ x, f x x = x) (a b : ℚ) :
    2 * f a b = a+b := by
  have h := add a b b a
  rw [add_comm b a, preserve, ← sym a b, ← two_mul] at h
  exact h.symm
#print axioms average
#print axioms half
#print axioms quarter
end Compression
