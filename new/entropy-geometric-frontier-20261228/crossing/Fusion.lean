/- An individually calibrated response and a second private context share
   one switch. Does a decoder erase the switch on the full product? -/
namespace Fusion

variable {I J : Type}
def Stable (f : I → Bool → Bool) (g : J → Bool → Bool) (D : Bool → Bool → Bool) :=
  ∀ i j, D (f i false) (g j false) = D (f i true) (g j true)

def flips (x : Bool → Bool) := x false ^^ x true

private theorem full (u : Bool → Bool) (hu : u false ≠ u true) (z : Bool) :
    ∃ h, u h = z := by
  by_cases h : u false = z
  · exact ⟨false, h⟩
  · refine ⟨true, ?_⟩
    revert h
    generalize u true = y at *
    generalize u false = x at *
    cases x <;> cases y <;> cases z <;> simp_all

private theorem stableAt {f : I → Bool → Bool} {g : J → Bool → Bool}
    {D : Bool → Bool → Bool} (s : Stable f g D) (i : I) (j : J) (h k : Bool) :
    D (f i h) (g j h) = D (f i k) (g j k) := by
  cases h <;> cases k
  · rfl
  · exact s i j
  · exact (s i j).symm
  · rfl

/-- A passive row, a pivotal row, and an active second reading force every
    switch-independent decoder to be constant on attained outputs. -/
theorem mixed {f : I → Bool → Bool} {g : J → Bool → Bool} {D : Bool → Bool → Bool}
    (s : Stable f g D) (p a : I) (b : J)
    (hp : f p false = f p true) (ha : f a false ≠ f a true)
    (hb : g b false ≠ g b true) (i : I) (j : J) (h : Bool) :
    D (f i h) (g j h) = D (f p false) (g b false) := by
  have row (y : Bool) : D (f p false) y = D (f p false) (g b false) := by
    obtain ⟨k, rfl⟩ := full _ hb y
    cases k
    · rfl
    · rw [hp, ← s p b, ← hp]
  by_cases hi : f i false ≠ f i true
  · obtain ⟨k, hk⟩ := full _ hi (f p false)
    rw [stableAt s i j h k, hk, row]
  · have fi (k : Bool) : f i k = f i false := by
      cases k <;> simp_all
    by_cases hj : g j false ≠ g j true
    · obtain ⟨k, hk⟩ := full _ ha (f i h)
      obtain ⟨l, hl⟩ := full _ hj (g j k)
      obtain ⟨t, ht⟩ := full _ ha (f p false)
      rw [stableAt s i j h l, hl, fi l, ← fi h, ← hk, stableAt s a j k t, ht, row]
    · have gj (k : Bool) : g j k = g j false := by
        cases k <;> simp_all
      obtain ⟨k, hk⟩ := full _ ha (f i h)
      obtain ⟨t, ht⟩ := full _ ha (f p false)
      rw [gj h, ← gj k, ← hk, stableAt s a j k t, ht, row]

/-- On restricted pairs the same cancellation test is local. -/
theorem restricted (f : I → Bool → Bool) (g : J → Bool → Bool) (R : I → J → Prop) :
    (∀ i j, R i j → (f i false ^^ g j false) = (f i true ^^ g j true)) ↔
    (∀ i j, R i j → flips (f i) = flips (g j)) := by
  have bit : ∀ a b c d : Bool, ((a ^^ c) = (b ^^ d)) ↔ ((a ^^ b) = (c ^^ d)) := by
    decide
  constructor
  · exact fun H i j e => (bit _ _ _ _).mp (H i j e)
  · exact fun H i j e => (bit _ _ _ _).mpr (H i j e)

#print axioms mixed
#print axioms restricted
end Fusion
