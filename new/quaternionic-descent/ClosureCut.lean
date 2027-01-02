import Std
namespace ClosureCut

-- A pure edge with both coefficients nonzero forces equality of
-- Kraus amplitudes at its endpoints. Independence is expressed by
-- the injectivity of the two-coordinate expansion.
theorem edge {K S : Type} (p : K → K → S)
    (basis : ∀ a b c d, p a b = p c d → a = c ∧ b = d)
    (left right : K → K)
    (l : Function.Injective left) (r : Function.Injective right)
    (a b e : K) (fixes : p (left a) (right b) = p (left e) (right e)) :
    a = b := by
  obtain ⟨u,v⟩ := basis _ _ _ _ fixes
  exact (l u).trans (r v).symm

-- Inductive connectedness, no assumption on edge alphabet or size.
inductive Path {V : Type} (edgeRel : V → V → Prop) (a : V) : V → Prop
  | start : Path edgeRel a a
  | next {x y : V} : Path edgeRel a x → edgeRel x y → Path edgeRel a y

theorem propagate {V K : Type} (R : V → V → Prop) (f : V → K)
    (same : ∀ x y, R x y → f x = f y)
    (x y : V) (p : Path R x y) : f x = f y := by
  induction p with
  | start => rfl
  | next _ e ih => exact ih.trans (same _ _ e)

-- On an edge the midpoint has the same length as both endpoints.
-- The parallelogram identity then forces the other diagonal to vanish.
theorem midpoint {S : Type} (dist2 : S → S → Nat)
    (sep : ∀ a b, dist2 a b = 0 → a = b)
    (a b : S) (normSq : Nat)
    (e : 4*normSq + dist2 a b = 2*normSq + 2*normSq) : a = b := by
  apply sep
  omega

#print axioms edge
#print axioms propagate
#print axioms midpoint
end ClosureCut
