import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
open ObeliskSearch

-- Seven square tests, one parity relation. Every pair of missing tests is a conflict.
abbrev Pair7 := {p : Fin 7 × Fin 7 // p.1 < p.2}
def pairEdge (p : Pair7) (i : Fin 7) := i = p.val.1 ∨ i = p.val.2

theorem pair_irredundant : Irredundant pairEdge := by
  rintro ⟨⟨i,j⟩,h⟩ ⟨⟨k,l⟩,g⟩ ne
  change i < j at h
  change k < l at g
  by_cases a : k = i ∨ k = j
  · refine ⟨l,.inr rfl,?_⟩
    intro b
    change l = i ∨ l = j at b
    exact ne (Subtype.ext (Prod.ext (by change i = k; omega) (by change j = l; omega)))
  · exact ⟨k,.inl rfl,a⟩

theorem futureSquares (s t : Fin 7 → Prop) :
    SameFuture pairEdge s t ↔
    ∀ p : Pair7, (s p.val.1 ∨ s p.val.2) ↔ (t p.val.1 ∨ t p.val.2) := by
  have h (p : Pair7) (u : Fin 7 → Prop) : Hit (pairEdge p) u ↔ u p.val.1 ∨ u p.val.2 := by
    constructor
    · rintro ⟨i,(rfl|rfl),v⟩
      · exact .inl v
      · exact .inr v
    · rintro (a|b)
      · exact ⟨_,.inl rfl,a⟩
      · exact ⟨_,.inr rfl,b⟩
  rw [memory_iff pair_irredundant]
  simp only [h]

#print axioms pair_irredundant
#print axioms futureSquares
