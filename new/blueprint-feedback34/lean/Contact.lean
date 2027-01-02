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

namespace Contact34
variable {V : Type}

-- On an independent group every legal edge looks like zero or a singleton.
theorem independent (g : V → Prop) (i j : V) (h : ¬(g i ∧ g j)) :
    (∃ u, ∀ x, g x → ((x = i ∨ x = j) ↔ x = u)) ∨
    (∀ x, g x → ¬(x = i ∨ x = j)) := by
  by_cases hi : g i
  · left
    refine ⟨i, ?_⟩
    intro x hx
    constructor
    · rintro (e|e)
      · exact e
      · exact False.elim (h ⟨hi,e ▸ hx⟩)
    · exact Or.inl
  by_cases hj : g j
  · left
    refine ⟨j, ?_⟩
    intro x hx
    constructor
    · rintro (e|e)
      · exact False.elim (hi (e ▸ hx))
      · exact e
    · exact Or.inr
  · right
    intro x hx
    rintro (rfl|rfl)
    · exact hi hx
    · exact hj hx

theorem edge_extra (g : V → Prop) (i j : V) (hi : g i) (hj : g j) (hne : i ≠ j) :
    (¬∀ x, g x → ¬(x = i ∨ x = j)) ∧
    ¬∃ u, ∀ x, g x → ((x = i ∨ x = j) ↔ x = u) := by
  constructor
  · intro h
    exact h i hi (Or.inl rfl)
  · rintro ⟨u, h⟩
    exact hne (((h i hi).mp (Or.inl rfl)).trans ((h j hj).mp (Or.inr rfl)).symm)

-- Six-column even extension of five length-five words. Each column contributes
-- a*(5-a) ≤ 6. Ten pairs would have to contribute at least four each.
theorem five (a : Nat) (ha : a ≤ 5) : a*(5-a) ≤ 6 ∧ 6*6 < 10*4 := by
  have h : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 := by omega
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl <;> decide

theorem forced (B a b c i j k : Nat) (sum : a+b+c=3*B)
    (h : a+1+i ≤ B+1 ∧ b+1+j ≤ B+1 ∧ c+1+k ≤ B+1) :
    a = B ∧ b = B ∧ c = B ∧ i = 0 ∧ j = 0 ∧ k = 0 := by omega
#print axioms independent
#print axioms edge_extra
#print axioms five
#print axioms forced
end Contact34
