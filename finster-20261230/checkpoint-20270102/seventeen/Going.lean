import Mathlib
/-! Things as sets of places; two things are other if they share an odd number of places. An act that carries one place to another is a pair `{p, q}`. -/
open Finset
namespace Going
variable {P : Type*} [DecidableEq P]
/-- **An act that only goes from place to place has no three sides:** of things with no place in common it meets two at most. So no record can be read in a world of such acts alone. -/
theorem no_three_sides (p q : P) (A : Fin 3 → Finset P) (apart : ∀ i j, i ≠ j → Disjoint (A i) (A j)) (other : ∀ i, Odd (({p, q} : Finset P) ∩ A i).card) : False := by
  have ne : ∀ i, ∃ x, x ∈ ({p, q} : Finset P) ∧ x ∈ A i := by
    intro i; have h := other i
    have : (({p, q} : Finset P) ∩ A i).Nonempty := by
      rw [← card_pos]; rcases h with ⟨k, hk⟩; omega
    obtain ⟨x, hx⟩ := this; exact ⟨x, (mem_inter.1 hx).1, (mem_inter.1 hx).2⟩
  choose f hf using ne
  have inj : Function.Injective f := by
    intro i j e; by_contra n
    exact disjoint_left.1 (apart i j n) (hf i).2 (e ▸ (hf j).2)
  have c : (univ.image f).card ≤ ({p, q} : Finset P).card := card_le_card (by intro x hx; obtain ⟨i, _, rfl⟩ := mem_image.1 hx; exact (hf i).1)
  rw [card_image_of_injective _ inj, card_univ, Fintype.card_fin] at c
  have := card_le_two (a := p) (b := q); omega
/-- The same for links, which are pairs: two links are silent when they share none (or are the same). And a thing that does have three sides takes a place to no place: with `c` of four places, `p` goes to the sum of the three others. -/
theorem goes_to_no_place (p a b d : P) (h1 : p ≠ a) (h2 : p ≠ b) (h3 : p ≠ d) (h4 : a ≠ b) (h5 : a ≠ d) (h6 : b ≠ d) :
    (symmDiff ({p} : Finset P) {p, a, b, d}) = {a, b, d} ∧ ({a, b, d} : Finset P).card = 3 := by
  constructor
  · ext x; simp only [mem_symmDiff, mem_singleton, mem_insert]; constructor
    · rintro (⟨rfl, h⟩ | ⟨h, n⟩); exact absurd (Or.inl rfl) h; exact h.resolve_left n
    · intro h; right; exact ⟨Or.inr h, by rintro rfl; rcases h with h | h | h; exacts [h1 h, h2 h, h3 h]⟩
  · rw [card_insert_of_not_mem (by simp [h4, h5]), card_insert_of_not_mem (by simp [h6]), card_singleton]
end Going
#print axioms Going.no_three_sides
#print axioms Going.goes_to_no_place
