import Pull

namespace Passage.Promise.Palette
open Finset Wrap Cap
open scoped Classical
set_option autoImplicit false
variable {k m : Nat}

/-- A missing color after every fixed recoding prevents m+1
    simultaneous labels on the actual prefix domain. -/
theorem missing (avoid : Domain k → (Alphabet k → Fin (m+1)) → Fin (m+1))
    (safe : ∀ x f, avoid x f ≠ f (Y x)) : ¬ Big avoid (m+1) := by
  rintro ⟨w,z,h⟩
  let f : Alphabet k → Fin (m+1) := Function.invFun w
  obtain ⟨x,e,v⟩ := h (z f)
  have l : f (w (z f)) = z f := Function.leftInverse_invFun w.injective _
  exact safe x f (by rw [v,e,l])

variable {U : Type} [Fintype U]

noncomputable def Blank (q : Finset U) (i : Fin (m+1)) (u : U) : Option (Fin (m+1)) :=
  if u ∈ q then none else some i

omit [Fintype U] in
theorem agree (q : Finset U) (i : Fin (m+1)) :
    ∀ u ∈ q, Blank q i u = none := by
  intro u h
  simp [Blank,h]

theorem dense (q : Finset U) (i : Fin (m+1))
    (few : 2*q.card ≤ Fintype.card U) :
    Fintype.card U ≤ 2*(univ.filter fun u => Blank q i u = some i).card := by
  have h : (univ.filter fun u => Blank q i u = some i) = qᶜ := by
    ext u
    by_cases e : u ∈ q <;> simp [Blank,e]
  rw [h,card_compl]
  omega

theorem hit (q s : Finset U) (many : Fintype.card U < 2*q.card)
    (mass : Fintype.card U ≤ 2*s.card) : ∃ u ∈ q, u ∈ s := by
  by_contra! h
  have sub : q ⊆ sᶜ := fun u e => mem_compl.mpr (h u e)
  have k := card_le_card sub
  rw [card_compl] at k
  omega

#print axioms missing
#print axioms agree
#print axioms dense
#print axioms hit
end Passage.Promise.Palette
