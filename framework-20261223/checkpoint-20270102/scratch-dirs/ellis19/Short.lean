import Mathlib
/-! # One start is enough. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
S = the start items, R = which of them are linked. K = the values of a comparison, such as 0 and 1. No lists of profiles. -/
namespace Short
section charge
variable {S K : Type*} [CommRing K] (R : S → S → Prop) [DecidableRel R]
/-- the comparison of two sums of start items, as in `Nets.lean` -/
noncomputable def B : (S →₀ K) →ₗ[K] (S →₀ K) →ₗ[K] K :=
  Finsupp.linearCombination K fun s => Finsupp.linearCombination K fun t => if R s t then (1 : K) else 0
theorem on_items (s t : S) (a b : K) : B R (Finsupp.single s a) (Finsupp.single t b) = a * (b * if R s t then 1 else 0) := by
  simp only [B, Finsupp.linearCombination_single, LinearMap.smul_apply, smul_eq_mul]
/-- **1. The charge comes with the start.** Say that each start item is charged. Then there is exactly one charge q for all sums of them that obeys the rule of step 23, q (u + v) = q u + q v + B u v. So the charge is not one more thing to supply. -/
theorem one_charge (sym : ∀ s t, R s t → R t s) (irr : ∀ s, ¬ R s s) :
    ∃! q : (S →₀ K) → K, (∀ s a, q (Finsupp.single s a) = a) ∧ ∀ u v, q (u + v) = q u + q v + B R u v := by
  classical
  letI : LinearOrder S := linearOrderOfSTO WellOrderingRel
  -- each link once: from the lesser item to the greater
  let H : S → S → Prop := fun s t => R s t ∧ s < t
  let l : (S →₀ K) →ₗ[K] K := Finsupp.linearCombination K fun _ => (1 : K)
  have half : ∀ u v : S →₀ K, B H u v + B H v u = B R u v := by
    intro u v
    refine Finsupp.induction_linear (p := fun u => B H u v + B H v u = B R u v) u ?_ ?_ ?_
    · dsimp only; rw [map_zero, map_zero, map_zero]; simp only [LinearMap.zero_apply, add_zero]
    · intro f g hf hg; dsimp only at hf hg ⊢; simp only [map_add, LinearMap.add_apply]; rw [← hf, ← hg]; ring
    · intro s a
      refine Finsupp.induction_linear (p := fun v => B H (Finsupp.single s a) v + B H v (Finsupp.single s a) = B R (Finsupp.single s a) v) v ?_ ?_ ?_
      · dsimp only; rw [map_zero, map_zero, map_zero]; simp only [LinearMap.zero_apply, add_zero]
      · intro f g hf hg; dsimp only at hf hg ⊢; simp only [map_add, LinearMap.add_apply]; rw [← hf, ← hg]; ring
      · intro t b; dsimp only; rw [on_items, on_items, on_items]
        by_cases h : R s t
        · rcases lt_trichotomy s t with k | k | k
          · rw [if_pos (show H s t from ⟨h, k⟩), if_neg (show ¬ H t s from fun x => lt_asymm k x.2), if_pos h]; ring
          · exact absurd (k ▸ h) (irr _)
          · rw [if_neg (show ¬ H s t from fun x => lt_asymm k x.2), if_pos (show H t s from ⟨sym _ _ h, k⟩), if_pos h]; ring
        · rw [if_neg (show ¬ H s t from fun x => h x.1), if_neg (show ¬ H t s from fun x => h (sym _ _ x.1)), if_neg h]; ring
  refine ⟨fun u => l u + B H u u, ⟨fun s a => ?_, fun u v => ?_⟩, ?_⟩
  · dsimp only; rw [on_items, if_neg (show ¬ H s s from fun x => irr _ x.1)]
    simp only [l, Finsupp.linearCombination_single, smul_eq_mul]; ring
  · dsimp only; simp only [map_add, LinearMap.add_apply]; rw [← half u v]; ring
  · rintro q ⟨h1, h2⟩; funext u
    refine Finsupp.induction_linear (p := fun u => q u = l u + B H u u) u ?_ ?_ ?_
    · dsimp only
      have := h2 0 0; rw [add_zero, map_zero, add_zero] at this
      rw [map_zero, map_zero, add_zero]; exact self_eq_add_left.mp this
    · intro f g hf hg; dsimp only at hf hg ⊢; rw [h2, hf, hg, ← half f g]; simp only [map_add, LinearMap.add_apply]; ring
    · intro s a; dsimp only; rw [h1, on_items, if_neg (show ¬ H s s from fun x => irr _ x.1)]
      simp only [l, Finsupp.linearCombination_single, smul_eq_mul]; ring
end charge
/-- the endless net of k dimensions, as in `Nets.lean` -/
def Grid (k : ℕ) (a b : Fin k → ℤ) : Prop := ∃ i, (b i = a i + 1 ∨ a i = b i + 1) ∧ ∀ j, j ≠ i → a j = b j
/-- the point p, moved by a in the direction i and by b in the direction j -/
def pt {k : ℕ} (p : Fin k → ℤ) (i j : Fin k) (a b : ℤ) : Fin k → ℤ := fun l => p l + if l = i then a else if l = j then b else 0
theorem pt_links {k : ℕ} (p : Fin k → ℤ) (i j : Fin k) (ij : i ≠ j) (a b c d : ℤ) :
    Grid k (pt p i j a b) (pt p i j c d) ↔ ((c = a + 1 ∨ a = c + 1) ∧ b = d) ∨ ((d = b + 1 ∨ b = d + 1) ∧ a = c) := by
  have at_i : ∀ a b, pt p i j a b i = p i + a := fun a b => by simp [pt]
  have at_j : ∀ a b, pt p i j a b j = p j + b := fun a b => by simp [pt, ij.symm]
  have at_l : ∀ a b l, l ≠ i → l ≠ j → pt p i j a b l = p l := fun a b l h1 h2 => by simp [pt, h1, h2]
  constructor
  · rintro ⟨l, h, g⟩
    by_cases li : l = i
    · subst li; rw [at_i, at_i] at h; have := g j ij.symm; rw [at_j, at_j] at this
      left; constructor
      · rcases h with h | h <;> [left; right] <;> linarith
      · linarith
    · by_cases lj : l = j
      · subst lj; rw [at_j, at_j] at h; have := g i ij; rw [at_i, at_i] at this
        right; constructor
        · rcases h with h | h <;> [left; right] <;> linarith
        · linarith
      · rw [at_l _ _ _ li lj, at_l _ _ _ li lj] at h; rcases h with h | h <;> linarith
  · rintro (⟨h, e⟩ | ⟨h, e⟩)
    · subst e; refine ⟨i, by rw [at_i, at_i]; rcases h with h | h <;> [left; right] <;> linarith, fun l hl => ?_⟩
      by_cases lj : l = j
      · subst lj; rw [at_j, at_j]
      · rw [at_l _ _ _ hl lj, at_l _ _ _ hl lj]
    · subst e; refine ⟨j, by rw [at_j, at_j]; rcases h with h | h <;> [left; right] <;> linarith, fun l hl => ?_⟩
      by_cases li : l = i
      · subst li; rw [at_i, at_i]
      · rw [at_l _ _ _ li hl, at_l _ _ _ li hl]
/-- six points round p: five in a row in one direction, and one beside p in the other -/
def six : Fin 6 → ℤ × ℤ := ![(-2, 0), (-1, 0), (0, 0), (1, 0), (2, 0), (0, 1)]
/-- the net of a cell: five in a row and a sixth at the middle one (`Forget.a_cell_from_six`) -/
def cell (x y : Fin 6) : Bool := [(0,1),(1,2),(2,3),(3,4),(2,5)].contains (x.val, y.val) || [(0,1),(1,2),(2,3),(3,4),(2,5)].contains (y.val, x.val)
/-- **2. There is a cell round every place.** In the endless net of k dimensions, for each place p and each two directions, these six points have the links of a cell and no others. -/
theorem a_cell_round_every_place {k : ℕ} (p : Fin k → ℤ) (i j : Fin k) (ij : i ≠ j) (x y : Fin 6) :
    Grid k (pt p i j (six x).1 (six x).2) (pt p i j (six y).1 (six y).2) ↔ cell x y = true := by
  rw [pt_links p i j ij]; revert x y; decide
end Short
#print axioms Short.one_charge
#print axioms Short.a_cell_round_every_place
