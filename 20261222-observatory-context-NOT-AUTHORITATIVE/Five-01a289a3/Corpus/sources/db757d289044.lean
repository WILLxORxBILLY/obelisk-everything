import Block
namespace Directions
namespace Positive
set_option maxHeartbeats 3000000

/-- Each new site only needs a missing colour among its old neighbours.
Its own image need not be a colour. No constraint between new sites is used. -/
theorem no_common_clique (col : V8 → V8 → C7)
    (sym : ∀ i j, col i j = col j i)
    (proper : ∀ i j k, i ≠ j → i ≠ k → col i j = col i k → j = k)
    (miss : ∀ a, ∃ c, ∀ i j, cross i a ≠ cross j a → col i j ≠ c) : False := by
  choose extra h using miss
  apply blocker col extra sym proper _ h
  intro a b eq
  let i : V8 := ⟨a.val+3,by omega⟩
  let row := fun j => if i = j then none else some (col i j)
  have inj : Function.Injective row := by
    intro j k e
    by_cases u : i = j
    · subst j
      by_cases v : i = k
      · exact v
      · simp [row,v] at e
    by_cases v : i = k
    · subst k; simp [row,u] at e
    exact proper i j k u v (by simpa [row,u,v] using e)
  have onto := ((Fintype.bijective_iff_injective_and_card row).mpr
    ⟨inj,by simp [V8,C7]⟩).2
  obtain ⟨j,e⟩ := onto (some (extra a))
  by_cases d : i = j
  · simp [row,d] at e
  have co : col i j = extra a := by simpa [row,d] using e
  have u : cross i a = cross j a := Classical.byContradiction fun g => h a i j g co
  have v : cross i b = cross j b := Classical.byContradiction fun g => h b i j g (co.trans eq)
  have ne : a.val+3 ≠ j.val := fun t => d (Fin.ext t)
  simp [cross,i] at u v
  rcases u with u|u <;> simp_all; omega

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms no_common_clique
end Positive
end Directions
