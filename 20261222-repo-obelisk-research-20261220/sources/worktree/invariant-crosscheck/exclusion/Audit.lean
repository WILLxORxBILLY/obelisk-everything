import Incidence
-- OPTIONAL semantics only. No declaration above imports this file.
-- Test the claim that mere prohibitions demand positive evidence elsewhere.
namespace Audit
open Incidence
variable (N : Net)
def respects (E : N.Point → Type) :=
  ∀ r, E (N.left r) → E (N.right r) → Empty
def Only (x y : N.Point) : Type := ULift (PLift (x = y))
def isolated (d : N.clean) (x : N.Point) : respects N (Only N x) := by
  intro r a b
  exact False.elim (d r (a.down.down.symm.trans b.down.down))

theorem positive (d : N.clean) (x y : N.Point) :
    (∀ E : N.Point → Type, respects N E → E x → Nonempty (E y)) ↔ x = y := by
  constructor
  · intro h
    obtain ⟨v⟩ := h (Only N x) (isolated N d x) ⟨⟨rfl⟩⟩
    exact v.down.down
  · rintro rfl _ _ g
    exact ⟨g⟩

def negative (E : N.Point → Type) (x y : N.Point) := E x → E y → Empty
def leftRight {E : N.Point → Type} (h : respects N E) (r : N.Record) :
    negative N E (N.left r) (N.right r) × negative N E (N.right r) (N.left r) :=
  ⟨h r,fun b a => h r a b⟩
end Audit
#print axioms Audit.positive
#print axioms Audit.leftRight

namespace Audit
open Incidence
variable (N : Net)
def EitherPoint (x y t : N.Point) : Type := PLift (x = t ∨ y = t)

theorem exactNegative (d : N.clean) (x y : N.Point) :
    (∀ E : N.Point → Type, respects N E → E x → E y → False) ↔ N.links x y := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro n
    have k : respects N (EitherPoint N x y) := by
      intro r a b
      apply False.elim
      rcases a.down with p|p <;> rcases b.down with q|q
      · exact False.elim (d r (p.symm.trans q))
      · exact False.elim (n ⟨r,.inl ⟨p.symm,q.symm⟩⟩)
      · exact False.elim (n ⟨r,.inr ⟨p.symm,q.symm⟩⟩)
      · exact False.elim (d r (p.symm.trans q))
    exact h _ k ⟨Or.inl rfl⟩ ⟨Or.inr rfl⟩
  · rintro ⟨r,⟨rfl,rfl⟩|⟨rfl,rfl⟩⟩ E k u v
    · exact Empty.elim (k r u v)
    · exact Empty.elim (k r v u)
end Audit
#print axioms Audit.exactNegative
