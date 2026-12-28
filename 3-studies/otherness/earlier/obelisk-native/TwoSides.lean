import OneSite
/-!
Two optional paths make the supplied repair impossible with either endpoint
assignment frozen. They leave simultaneous repair unchanged. Colors index actual
Obelisk points via OneSite.position. No special point is pinned in the instance.
-/
namespace TwoSides
open OneSite Inevitable Obelisk Endpoint

def detour (x y q : C) : Prop := edge x q ∧ edge q y

theorem free (x y : C) : ∃ q, detour x y q := by
  simp only [detour,edge_iff]
  revert x y
  decide

def augmented (F : List Clause) (s : Bool) (z : P) (l r : C) : Prop :=
  finalRecord F s z ∧ detour 0 (bit s) l ∧ detour 0 (bit s) r

theorem start (F : List Clause) : augmented F false inside 1 2 := by
  refine ⟨supplied_with_interior F,?_⟩
  simp only [detour,edge_iff]
  decide

theorem jointly (F : List Clause) :
    (∃ s z l r, augmented F s z l r ∧ IsCell (atPt z)) ↔ Sat F := by
  rw [← eliminate]
  constructor
  · rintro ⟨s,z,l,r,h,hz⟩
    exact ⟨s,z,h.1,hz⟩
  · rintro ⟨s,z,h,hz⟩
    obtain ⟨q,hq⟩ := free 0 (bit s)
    exact ⟨s,z,q,q,⟨h,hq,hq⟩,hz⟩

-- A successful reassignment has three cells on the last row. Each
-- path makes another triangle on the same edge, so both path middles
-- equal the last cell. The original path middles had distinct depths
-- on BOTH sides. This proof works without palette normalization.
theorem third_unique : ∀ x y i j : C,
    (x ≠ y ∧ i ≠ x ∧ i ≠ y ∧ j ≠ x ∧ j ≠ y) → i = j := by decide

theorem both_change {x y l r : C} {z : P}
    (h : fits () a b (position x) (position y) z)
    (hl : detour x y l) (hr : detour x y r) :
    l = r ∧
    ((position l).1 ≠ (position 1).1 ∨ (position r).1 ≠ (position 2).1) ∧
    ((position l).2 ≠ (position 1).2 ∨ (position r).2 ≠ (position 2).2) := by
  have xy := (edge_iff x y).mp ⟨z,h⟩
  simp only [detour,edge_iff] at hl hr
  have e := third_unique x y l r ⟨xy,Ne.symm hl.1,hl.2,Ne.symm hr.1,hr.2⟩
  subst r
  have h₁ : (position 1).1 ≠ (position 2).1 := by decide +kernel
  have h₂ : (position 1).2 ≠ (position 2).2 := by decide +kernel
  refine ⟨rfl,?_,?_⟩
  · by_cases e₁ : (position l).1 = (position 1).1
    · exact Or.inr (fun h => h₁ (e₁.symm.trans h))
    · exact Or.inl e₁
  · by_cases e₂ : (position l).2 = (position 1).2
    · exact Or.inr (fun h => h₂ (e₂.symm.trans h))
    · exact Or.inl e₂

#print axioms start
#print axioms jointly
#print axioms both_change
end TwoSides
