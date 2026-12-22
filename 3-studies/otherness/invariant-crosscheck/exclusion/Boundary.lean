import Incidence
namespace Incidence
namespace Net
variable (N : Net)

-- A strict inclusion between incident positions needs at least four points.
theorem four (d : N.clean) {x y u : N.Point}
    (e : N.links x u) (h : N.strict x y) :
    ∃ v, N.links y u ∧ N.links y v ∧ ¬ N.links x v ∧
      x ≠ y ∧ x ≠ u ∧ x ≠ v ∧ y ≠ u ∧ y ≠ v ∧ u ≠ v := by
  have p := h.1 u e
  have notxy : ¬ N.links x y := fun a => (N.incomparable d a).1 h.1
  have witness : ∃ v, N.links y v ∧ ¬ N.links x v := by
    apply Classical.byContradiction
    intro n
    exact h.2 (fun t g => Classical.byContradiction fun k => n ⟨t,g,k⟩)
  obtain ⟨v,q,n⟩ := witness
  refine ⟨v,p,q,n,?_,?_,?_,?_,?_,?_⟩
  · rintro rfl; exact h.2 (N.self _)
  · rintro rfl; exact N.silent d _ e
  · rintro rfl; exact notxy (N.flip q)
  · rintro rfl; exact N.silent d _ p
  · rintro rfl; exact N.silent d _ q
  · rintro rfl; exact n e
end Net

namespace Path
inductive Place where | a | b | c | d
inductive Record where | ab | bc | cd
open Place Record
def line : Net where
  Point := Place
  Record := Record
  left
    | ab => a
    | bc => b
    | cd => c
  right
    | ab => b
    | bc => c
    | cd => d

theorem clean : line.clean := by
  intro e h
  cases e <;> cases h

theorem sharp : line.links a b ∧ line.strict a c := by
  refine ⟨⟨ab,.inl ⟨rfl,rfl⟩⟩,?_,?_⟩
  · rintro t ⟨e,h⟩
    cases e <;> simp [line] at h
    subst t
    exact ⟨bc,.inr ⟨rfl,rfl⟩⟩
  · intro h
    obtain ⟨e,g⟩ := h d ⟨cd,.inl ⟨rfl,rfl⟩⟩
    cases e <;> simp [line] at g

theorem distinctSafe : line.safe Eq ∧ line.safe line.covered ∧
    line.covered a c ∧ a ≠ c := by
  exact ⟨line.identity,line.compatible,sharp.2.1,fun h => by cases h⟩
end Path

-- A single, unordered exclusion cannot orient its own ends.
def one : Net where
  Point := Option Unit
  Record := Unit
  left _ := none
  right _ := some ()

def exchange : one.Point → one.Point
  | none => some ()
  | some _ => none

theorem single (x y : one.Point) : one.links x y ↔ x ≠ y := by
  cases x <;> cases y <;> simp [Net.links,one]

theorem symmetry (x y : one.Point) :
    exchange (exchange x) = x ∧ (one.links (exchange x) (exchange y) ↔ one.links x y) := by
  rw [single,single]
  cases x <;> cases y <;> simp [exchange,one]

theorem noDirection (A : one.Point → one.Point → Prop)
    (inv : ∀ x y, A x y → A (exchange x) (exchange y)) :
    A none (some ()) ↔ A (some ()) none :=
  ⟨inv _ _,inv _ _⟩
end Incidence
#print axioms Incidence.Net.four
#print axioms Incidence.Path.sharp
#print axioms Incidence.Path.distinctSafe
#print axioms Incidence.noDirection
