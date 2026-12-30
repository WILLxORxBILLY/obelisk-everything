import Escape
namespace Passage.Promise.Escape
open scoped Classical
set_option autoImplicit false
variable {X : Type} {m : Nat} {A : X → Prop} {E : X → Nat → Nat → Nat → Prop}

def Common (E : X → Nat → Nat → Nat → Prop) (m : Nat) (x : X) :=
  ∃ i, ∀ b, 0 < b → b ≤ m → E x 0 b i

/-- Commonality need only hold at negative sources, across lower cut zero. -/
theorem exactMark (ok : Cut A E m) (pos : 0 < m)
    (same : ∀ x, ¬ A x → Common E m x) (x : X) :
    Mark E m x ↔ ¬ A x := by
  constructor
  · exact fun mark ax => oneSided ok x ax mark
  intro nx
  by_contra miss
  exact disjoint ok x nx miss pos (same x nx)

/-- Logical converse at the level of ranks. Certifying rank zero on
    arbitrary nested inputs is a separate complexity premise. -/
def canonical (A : X → Prop) (x : X) (a b i : Nat) : Prop :=
  i = if (if A x then b else a) = 0 then 1 else 0

theorem canonicalCut (A : X → Prop) (pos : 0 < m) : Cut A (canonical A) m := by
  intro x a b _ _
  refine ⟨⟨_,rfl⟩,?_⟩
  intro i h
  unfold canonical at h
  by_cases q : (if A x then b else a) = 0
  · rw [ite_eq_left q] at h
    omega
  · rw [ite_eq_right q] at h
    omega

theorem canonicalCommon (x : X) (n : ¬ A x) : Common (canonical A) m x := by
  exact ⟨1,fun b _ _ => by simp [canonical,n]⟩

#print axioms exactMark
#print axioms canonicalCut
#print axioms canonicalCommon
end Passage.Promise.Escape
