import Std
namespace Contact34
variable {X Y : Type}

-- Once a carry label is fixed, any common noisy later response
-- forces the entire equality signature on its possible baselines.
theorem signature (fibre : X → Prop) (possible : X → Y → Prop) (dec : X → Y → Prop)
    (ok : ∀ x z y, fibre x → possible z y → (dec x y ↔ x = z))
    {z w : X} {y : Y} (hz : possible z y) (hw : possible w y) :
    ∀ x, fibre x → (x = z ↔ x = w) := by
  intro x hx
  exact (ok x z y hx hz).symm.trans (ok x w y hx hw)

theorem full (possible : X → Y → Prop) (dec : X → Y → Prop)
    (ok : ∀ x z y, possible z y → (dec x y ↔ x = z))
    {z w : X} {y : Y} (hz : possible z y) (hw : possible w y) : z = w :=
  (ok z w y hw).mp ((ok z z y hz).mpr rfl)

theorem collapse (fibre : X → Prop) (z w : X) :
    (∀ x, fibre x → (x = z ↔ x = w)) ↔
    (z = w ∨ (¬fibre z ∧ ¬fibre w)) := by
  constructor
  · intro h
    by_cases e : z = w
    · exact Or.inl e
    · exact Or.inr ⟨fun hz => e ((h z hz).mp rfl),fun hw => e ((h w hw).mpr rfl).symm⟩
  · rintro (rfl|⟨hz,hw⟩) x hx
    · rfl
    · constructor
      · rintro rfl
        exact (hz hx).elim
      · rintro rfl
        exact (hw hx).elim

theorem plateau (m a p : Nat) (ha : a ≤ m) (hp : p ≤ m + a + 1) :
    p < (m-a) + 2*(a+1) := by omega

theorem balance (d c l r : Nat) (total : l+r = d + 3*c)
    (left : l ≤ r+1) (right : r ≤ l+1) :
    2*l ≤ d + 2*c + c + 1 ∧ 2*r ≤ d + 2*c + c + 1 := by omega

theorem volumes : 231*16*21*64 = 4967424 ∧
    2^27 < 4967424*28 ∧ 4967424*29 ≤ 2^28 ∧ 8*6 > 2^5 ∧
    2^23 < 620928*24 ∧ 620928*25 ≤ 2^24 ∧ 77616 > 2^16 := by decide +kernel

#print axioms signature
#print axioms full
#print axioms collapse
#print axioms plateau
#print axioms balance
#print axioms volumes
end Contact34
