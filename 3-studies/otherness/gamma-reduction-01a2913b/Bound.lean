import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Card
namespace Compass
open Finset
variable {X : Type} [DecidableEq X]

-- P,Q are the two sides of the alternating cut. The labels of the moves have
-- already been forgotten. Injectivity here follows from retaining all inputs.
theorem necessary (P Q : Finset X) (f : X → X)
    (inj : Function.Injective f)
    (cross : ∀ x ∈ P, f x ∉ P → f x ∈ Q) :
    P.card ≤ Q.card + (P.filter fun x => f x ∈ P).card := by
  have sub : (P.filter fun x => f x ∉ P).image f ⊆ Q := by
    apply image_subset_iff.mpr
    intro x hx
    exact cross x (mem_filter.mp hx).1 (mem_filter.mp hx).2
  have h := card_le_card sub
  rw [card_image_of_injective _ inj] at h
  have hc := card_filter_add_card_filter_not (s := P) (fun x => f x ∈ P)
  omega

theorem primitiveImage (P Q : Finset X) (f : X → X)
    (cross : ∀ x ∈ P, f x ∈ Q) :
    ((P ∪ Q).image f).card ≤ 2*Q.card := by
  rw [image_union]
  have hp := card_le_card (image_subset_iff.mpr cross)
  have hq := card_image_le (s := Q) (f := f)
  have hu := card_union_le (P.image f) (Q.image f)
  omega

omit [DecidableEq X] in
theorem crowded (f : X → X) (x y u v : X) (ne : x ≠ y)
    (only : f y = u) (choices : f x = v ∨ f x = u)
    (preserve : Function.Injective f) : f x = v := by
  rcases choices with h|h
  · exact h
  · exact False.elim (ne (preserve (h.trans only.symm)))

-- At a tight optimum, no member of the minority goes to the minority.
theorem tight (P Q : Finset X) (f : X → X)
    (inj : Function.Injective f)
    (dis : ∀ x ∈ Q, x ∉ P)
    (cross : ∀ x ∈ P, f x ∉ P → f x ∈ Q)
    (eq : P.card = Q.card + (P.filter fun x => f x ∈ P).card) :
    ∀ x ∈ Q, f x ∉ Q := by
  let R := P.filter fun x => f x ∉ P
  have sub : R.image f ⊆ Q := by
    apply image_subset_iff.mpr
    intro x hx
    exact cross x (mem_filter.mp hx).1 (mem_filter.mp hx).2
  have same : R.image f = Q := by
    apply eq_of_subset_of_card_le sub
    rw [card_image_of_injective _ inj]
    unfold R
    have hc := card_filter_add_card_filter_not (s := P) (fun x => f x ∈ P)
    omega
  intro x hx he
  rw [← same] at he
  obtain ⟨y,hy,e⟩ := mem_image.mp he
  have hyx : y = x := inj e
  subst y
  exact dis x hx (mem_filter.mp hy).1
#print axioms necessary
#print axioms primitiveImage
#print axioms crowded
#print axioms tight
end Compass
