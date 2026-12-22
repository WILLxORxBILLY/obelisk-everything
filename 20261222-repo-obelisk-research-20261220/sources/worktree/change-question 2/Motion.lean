import ObeliskV6.Bridges.RefinementTable

/-! Compare a motionless instrument with translation by the asked charge.
The answer may be evaluated before or after this particular motion. -/
set_option autoImplicit false
namespace ChangeQuestion.Motion
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
instance (P : G → Prop) [DecidablePred P] : Decidable (∀ x, P x) :=
  decidable_of_iff (∀ a b : Bool, P (a,b)) ⟨fun h ⟨a,b⟩ => h a b,fun h a b => h (a,b)⟩
instance (P : G → Prop) [DecidablePred P] : Decidable (∃ x, P x) :=
  decidable_of_iff (∃ a b : Bool, P (a,b))
    ⟨fun ⟨a,b,h⟩ => ⟨(a,b),h⟩,fun ⟨⟨a,b⟩,h⟩ => ⟨a,b,h⟩⟩

theorem reversible (x p : G) :
    chiB x (add p x) = chiB x p ∧ add (add p x) x = p := by
  revert x p
  decide +kernel

theorem compose (x y p : G) : add (add p x) y = add p (add x y) := by
  revert x y p
  decide +kernel

theorem relative (x y p q : G) :
    xor (chiB y (add p x)) (chiB y (add q x)) = xor (chiB y p) (chiB y q) := by
  revert x y p q
  decide +kernel

/-- Among properties of two states moved together, precisely the functions
of their difference survive all translations. -/
theorem invariant {β : Type} (f : G → G → β) :
    (∀ x p q, f (add p x) (add q x) = f p q) ↔
    ∃ g : G → β, ∀ p q, f p q = g (add p q) := by
  constructor
  · intro h
    refine ⟨f zero, fun p q => ?_⟩
    have eq : add p p = zero ∧ add q p = add p q := by revert p q; decide
    simpa only [eq.1, eq.2] using (h p p q).symm
  · rintro ⟨g,h⟩ x p q
    have eq : add (add p x) (add q x) = add p q := by revert x p q; decide
    rw [h,h p q,eq]

theorem no_unary {β : Type} (f : G → β)
    (h : ∀ x, x ≠ zero → ∀ p, f (add p x) = f p) (p q : G) : f p = f q := by
  have reach : p = q ∨ (add p q ≠ zero ∧ add p (add p q) = q) := by
    revert p q
    decide
  rcases reach with e|⟨ne,e⟩
  · rw [e]
  · exact (h _ ne p).symm.trans (congrArg f e)

/-- Even local reversible processing of one shared incoming label at two
distinct settings makes the two labels at readout unequal. -/
theorem split (x y p : G) (ne : x ≠ y) :
    (chiB x (add p x), chiB y (add p y)) = (chiB x p, chiB y p) ∧
    add p x ≠ add p y := by
  revert x y p
  decide +kernel

theorem profile (a b c : Bool) :
    (∃ p : G, (chiB gX p,chiB gZ p,chiB gXZ p) = (a,b,c)) ↔
    xor (xor a b) c = false := by
  revert a b c
  decide +kernel

end ChangeQuestion.Motion
#print axioms ChangeQuestion.Motion.reversible
#print axioms ChangeQuestion.Motion.compose
#print axioms ChangeQuestion.Motion.relative
#print axioms ChangeQuestion.Motion.invariant
#print axioms ChangeQuestion.Motion.no_unary
#print axioms ChangeQuestion.Motion.split
#print axioms ChangeQuestion.Motion.profile
