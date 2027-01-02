import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.Module.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic
/-! # All closes, or nothing does. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 654)
Steps of m kinds, and v i how often the row v does step i, forth less back. C is the set of rows that lead back: with two rows their sum leads back, and the row done backwards.
1. `one_step`   if it makes no difference which way of step i is forth, and some row in C does step i at all, then some number of steps i alone leads back.
2. `all_or_none` if it makes no difference either which step is which, then either no row leads back but the empty one, or there is a number N > 0 so that each step done N times leads back.
3. `goes_on`     so if one step can be repeated without end and never leads back, no row leads back at all: nothing is rolled up. -/
open Finset
namespace AllOrNone
variable {m : Type*} [DecidableEq m]
/-- turn round which way of step i is forth -/
def other_way (i : m) (v : m → ℤ) : m → ℤ := Function.update v i (-v i)
theorem one_step (C : AddSubgroup (m → ℤ)) (way : ∀ i, ∀ v ∈ C, other_way i v ∈ C) {v : m → ℤ} (hv : v ∈ C) (i : m) : Pi.single i (2 * v i) ∈ C := by
  have h := C.sub_mem hv (way i v hv)
  have e : v - other_way i v = Pi.single i (2 * v i) := by
    funext j
    by_cases h : j = i
    · subst h; simp [other_way]; ring
    · simp [other_way, h]
  rwa [e] at h
theorem all_or_none (C : AddSubgroup (m → ℤ)) (way : ∀ i, ∀ v ∈ C, other_way i v ∈ C) (which : ∀ s : Equiv.Perm m, ∀ v ∈ C, v ∘ s ∈ C) : (∀ v ∈ C, v = 0) ∨ ∃ N : ℤ, 0 < N ∧ ∀ i, Pi.single i N ∈ C := by
  by_cases z : ∀ v ∈ C, v = 0
  · exact Or.inl z
  · right
    push_neg at z
    obtain ⟨v, hv, ne⟩ := z
    obtain ⟨i, hi⟩ := Function.ne_iff.1 ne
    have hi : v i ≠ 0 := hi
    have a := one_step C way hv i
    have b : ∀ j, Pi.single j (2 * v i) ∈ C := fun j => by
      have := which (Equiv.swap i j) _ a
      have e : (Pi.single i (2 * v i) : m → ℤ) ∘ Equiv.swap i j = Pi.single j (2 * v i) := by
        funext k
        simp only [Function.comp, Pi.single_apply]
        by_cases h : k = j
        · subst h; simp
        · rw [if_neg h, if_neg]
          intro c
          apply h
          have := congrArg (Equiv.swap i j) c
          simpa using this
      rwa [e] at this
    refine ⟨|2 * v i|, abs_pos.2 (by omega), fun j => ?_⟩
    rcases abs_choice (2 * v i) with h | h <;> rw [h]
    · exact b j
    · rw [Pi.single_neg]; exact C.neg_mem (b j)
theorem goes_on (C : AddSubgroup (m → ℤ)) (way : ∀ i, ∀ v ∈ C, other_way i v ∈ C) (which : ∀ s : Equiv.Perm m, ∀ v ∈ C, v ∘ s ∈ C) (i : m) (endless : ∀ N : ℤ, 0 < N → Pi.single i N ∉ C) : ∀ v ∈ C, v = 0 := by
  rcases all_or_none C way which with h | ⟨N, p, h⟩
  · exact h
  · exact absurd (h i) (endless N p)
end AllOrNone
#print axioms AllOrNone.one_step
#print axioms AllOrNone.all_or_none
#print axioms AllOrNone.goes_on
