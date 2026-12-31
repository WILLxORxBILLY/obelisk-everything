import Mathlib
/-! # How do a fine part and a coarse part of space join? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
namespace Seam
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- x turned by y (F18) -/
def turn (y x : V) : V := x + B x y • y
theorem two (z : V) : z + z = 0 := by rw [← two_smul (ZMod 2) z, show (2 : ZMod 2) = 0 by decide, zero_smul]
/-- **1. A sheet has no rim.** Let the old place a become the two new places o and i. Let c be a place that is next to both and is not itself cut in two. Then the region o + i is silent to c. So if a and c were next to each other, that is lost. -/
theorem no_rim (o i c : V) (ho : B o c = 1) (hi : B i c = 1) : B (o + i) c = 0 := by rw [map_add, LinearMap.add_apply, ho, hi]; decide
/-- **2. A closed sheet reads right.** Every old place j is the sum of an outer part o j and an inner part i j. (For a place off the sheet one of the two is nothing.) Every old link lies outside only, or inside only, or in the sheet. In the sheet it is there twice, once outside and once inside, and there is just one slanting link more. Places that were not next to each other have no link at all. Then all old places read each other as before. -/
theorem closed_sheet {ι : Type*} (o i : ι → V) (next : ι → ι → Prop)
    (link : ∀ j k, next j k → (B (o j) (o k) = 1 ∧ B (i j) (i k) = 0 ∧ B (o j) (i k) = 0 ∧ B (i j) (o k) = 0) ∨ (B (o j) (o k) = 0 ∧ B (i j) (i k) = 1 ∧ B (o j) (i k) = 0 ∧ B (i j) (o k) = 0) ∨
      (B (o j) (o k) = 1 ∧ B (i j) (i k) = 1 ∧ B (o j) (i k) + B (i j) (o k) = 1))
    (none : ∀ j k, j ≠ k → ¬ next j k → B (o j) (o k) = 0 ∧ B (i j) (i k) = 0 ∧ B (o j) (i k) = 0 ∧ B (i j) (o k) = 0) :
    (∀ j k, next j k → B (o j + i j) (o k + i k) = 1) ∧ ∀ j k, j ≠ k → ¬ next j k → B (o j + i j) (o k + i k) = 0 := by
  have sum : ∀ j k, B (o j + i j) (o k + i k) = B (o j) (o k) + B (i j) (i k) + (B (o j) (i k) + B (i j) (o k)) := by intro j k; simp only [map_add, LinearMap.add_apply]; ring
  refine ⟨fun j k h => ?_, fun j k hne h => ?_⟩
  · rw [sum]; rcases link j k h with ⟨a, b, c, d⟩ | ⟨a, b, c, d⟩ | ⟨a, b, c⟩
    · rw [a, b, c, d]; decide
    · rw [a, b, c, d]; decide
    · rw [a, b, c]; decide
  · obtain ⟨a, b, c, d⟩ := none j k hne h; rw [sum, a, b, c, d]; decide
/-- **3. One act for each place of the sheet.** Let i be the spare item for the old place a, and next to it. Then a turned by i is the outer part, and a is the sum of the two. -/
theorem one_act (alt : ∀ x, B x x = 0) (a i : V) (h : B a i = 1) : a = turn B i a + i ∧ B (turn B i a) i = 1 := by
  have e : turn B i a = a + i := by unfold turn; rw [h, one_smul]
  rw [e]; exact ⟨by rw [add_assoc, two, add_zero], by rw [map_add, LinearMap.add_apply, h, alt]; decide⟩
end Seam
#print axioms Seam.no_rim
#print axioms Seam.closed_sheet
#print axioms Seam.one_act
