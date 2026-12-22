import Mathlib.Logic.Function.Basic

/-!
The exchange acts on one type. The three inputs have roles, but the
first two are interchangeable. All inputs here are abstract elements.
-/
namespace Universal

structure Exchange (P : Type) where
  s : P → P → P → P
  sym : ∀ a b x, s a b x = s b a x
  fixed : ∀ a b, a ≠ b → ∀ x, s a b x = x ↔ x = a ∨ x = b
  twice : ∀ a b x, s a b (s a b x) = x
  carry : ∀ a b c d x, s a b (s c d x) = s (s a b c) (s a b d) (s a b x)

namespace Exchange
variable {P : Type} (L : Exchange P)

theorem reciprocal {a b c d : P} (hab : a ≠ b) (hcd : c ≠ d)
    (h : L.s a b c = d) : L.s c d a = b := by
  have k : L.s a b d = c := by rw [← h,L.twice]
  have e : L.s a b a = a := (L.fixed _ _ hab _).mpr (.inl rfl)
  have f : L.s a b (L.s c d a) = L.s c d a := by
    rw [L.carry,h,k,e,L.sym d c]
  rcases (L.fixed _ _ hab _).mp f with r|r
  · rcases (L.fixed _ _ hcd _).mp r with rfl|rfl
    · exact (hcd (e.symm.trans h)).elim
    · exact (hcd (k.symm.trans e)).elim
  · exact r

/-- For two other ports x,y there is a unique anchor a such that the
exchange fixing the reference point and a sends x to y. -/
theorem center {o x y : P} (hx : x ≠ o) (hy : y ≠ o) :
    ∃! a : P, a ≠ o ∧ L.s o a x = y := by
  by_cases h : x = y
  · subst y
    refine ⟨x, ⟨hx,(L.fixed _ _ hx.symm _).mpr (.inr rfl)⟩, ?_⟩
    rintro a ⟨ha,he⟩
    exact (((L.fixed _ _ ha.symm _).mp he).resolve_left hx).symm
  · have ne : L.s x y o ≠ o := fun e =>
      ((L.fixed _ _ h _).mp e).elim (fun t => hx t.symm) (fun t => hy t.symm)
    refine ⟨_,⟨ne,L.reciprocal h ne.symm rfl⟩,?_⟩
    rintro a ⟨ha,he⟩
    exact (L.reciprocal ha.symm h he).symm
end Exchange
end Universal
#print axioms Universal.Exchange.reciprocal
#print axioms Universal.Exchange.center
