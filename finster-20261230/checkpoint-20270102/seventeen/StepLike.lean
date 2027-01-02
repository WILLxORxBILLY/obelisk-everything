import Mathlib
/-! A net with `D` directions. Steps in different directions are other (1), a step is silent to itself (0). What two steps make compares with step `l` as `c i l + c j l`.
Only comparing of steps with steps goes in: no cell, no word, no place. -/
namespace StepLike
def c {D : ℕ} (i j : Fin D) : ZMod 2 := if i = j then 0 else 1
/-- what the two steps `i`, `j` make compares with all steps as some step `k` does -/
def Like (D : ℕ) : Prop := ∀ i j : Fin D, i ≠ j → ∃ k, ∀ l, c i l + c j l = c k l
/-- **From two directions on, that is so for three, and for no other number.** -/
theorem just_three (D : ℕ) (h2 : 2 ≤ D) : Like D ↔ D = 3 := by
  constructor
  · intro h
    have n01 : (⟨0, by omega⟩ : Fin D) ≠ ⟨1, by omega⟩ := by simp
    obtain ⟨k, hk⟩ := h ⟨0, by omega⟩ ⟨1, by omega⟩ n01
    have k0 : k ≠ ⟨0, by omega⟩ := by rintro rfl; have := hk ⟨0, by omega⟩; simp [c] at this
    have k1 : k ≠ ⟨1, by omega⟩ := by rintro rfl; have := hk ⟨1, by omega⟩; simp [c] at this
    by_contra ne
    have big : 2 ≤ (k : ℕ) := by
      have a : (k : ℕ) ≠ 0 := fun e => k0 (Fin.ext e)
      have b : (k : ℕ) ≠ 1 := fun e => k1 (Fin.ext e)
      omega
    have four : 4 ≤ D := by have := k.2; omega
    -- a step `l` that is none of 0, 1, k
    obtain ⟨l, l0, l1, lk⟩ : ∃ l : Fin D, l ≠ ⟨0, by omega⟩ ∧ l ≠ ⟨1, by omega⟩ ∧ l ≠ k := by
      by_cases e : (k : ℕ) = 2
      · exact ⟨⟨3, by omega⟩, by simp, by simp, fun h => by rw [← h] at e; simp at e⟩
      · exact ⟨⟨2, by omega⟩, by simp, by simp, fun h => e (by rw [← h])⟩
    have := hk l
    rw [c, c, c, if_neg l0.symm, if_neg l1.symm, if_neg lk.symm] at this
    exact absurd this (by decide)
  · rintro rfl; unfold Like c; decide
end StepLike
#print axioms StepLike.just_three
