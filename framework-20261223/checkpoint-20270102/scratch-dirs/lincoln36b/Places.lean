/-
Places.lean -- can "the last question has one answer everywhere" (`Turn.Uniform`) be had from F19, or from "no place is preferred"? No. Lean 4.15.0, core only. No `sorry`. Imports Turn.
The eighteen things of `Turn.mixed` have both answers. There
1. `crossing`   F19 holds: turns carry the makings along.
2. `swapped`    any two others a and b are changed into each other by one turn, the one by [a, b]. So no thing is singled out in a part that hangs together.
So neither gives it.
3. `threes_alike` what does give it: that any two threes that compare alike (each other to the two others, the third not the same as what the first two make) can be changed into each other by a change that keeps comparisons and makings.
But that says of threes just what the table says: only how the three compare counts.
-/
import Turn
namespace Places
open Turn
theorem crossing : ∀ u v w, T moved around u (T moved around v w) = T moved around (T moved around u v) (T moved around u w) := by decide +kernel
theorem swapped : ∀ a b, moved a b = true → T moved around (around a b) a = b ∧ T moved around (around a b) b = a := by decide +kernel
/-- both answers, with F19 -/
theorem not_from_the_crossing : World moved around ∧ (∀ u v w, T moved around u (T moved around v w) = T moved around (T moved around u v) (T moved around u w)) ∧ ¬ Uniform moved around true ∧ ¬ Uniform moved around false := by
  refine ⟨mixed.1, crossing, fun h => ?_, fun h => ?_⟩
  · have := h 0 3 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (fun s => absurd (s 7) (by decide +kernel)); revert this; decide +kernel
  · have := h 0 1 3 (by decide +kernel) (by decide +kernel) (by decide +kernel) (fun s => absurd (s 2) (by decide +kernel)); revert this; decide +kernel
/-- **What would give it.** Any two threes that compare alike are alike. Then the last question has one answer everywhere. -/
theorem threes_alike {U : Type} {D : U → U → Bool} {m : U → U → U}
    (alike : ∀ u v k u' v' k', D u v = true → D u k = true → D v k = true → ¬ Same D k (m u v) → D u' v' = true → D u' k' = true → D v' k' = true → ¬ Same D k' (m u' v') →
      ∃ f : U → U, (∀ a b, D (f a) (f b) = D a b) ∧ (∀ a b, D a b = true → f (m a b) = m (f a) (f b)) ∧ f u = u' ∧ f v = v' ∧ f k = k') : Uniform D m true ∨ Uniform D m false := by
  refine Classical.byCases (p := Uniform D m false) .inr fun no => .inl fun u v k uv uk vk s => ?_
  cases h : D (m u v) k with
  | true => rfl
  | false =>
    refine absurd (fun u' v' k' uv' uk' vk' s' => ?_) no
    obtain ⟨f, keep, make, rfl, rfl, rfl⟩ := alike u v k u' v' k' uv uk vk s uv' uk' vk' s'
    rw [← make u v uv, keep]; exact h
end Places
#print axioms Places.crossing
#print axioms Places.swapped
#print axioms Places.not_from_the_crossing
#print axioms Places.threes_alike
