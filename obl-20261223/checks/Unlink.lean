/- Agent-written, 2026-12-30. Step 21: which questions of side 3 unlink sides 1 and 2 (DERIVATION step 21). When side 3 asks
along (u, v), the link left between sides 1 and 2 is link₀ u² + mix u v + link₁ v² (Obl.lean's and Three.lean's
link_after_asking), and T = mix² - 4 link₀ link₁ is the three-way number. Step 21 said: T > 0, two directions unlink them;
T = 0, one does, or all do; T < 0, none does (cannot_unlink, over whole numbers). The count for T ≥ 0 was the algebra of one
quadratic, not written down. Here all of it, over any ordered field, so for real directions too, with the root of T given
as a number whose square is T. A direction is (u, v); "along d" is u d₂ - v d₁ = 0.
- T < 0: only (0, 0) leaves no link (none_unlinks).
- T > 0: two directions, not along each other, and a question unlinks exactly when it is along one of them (two_unlink).
- T = 0: if the form is not zero, one direction, and a question unlinks exactly when it is along it (one_unlinks);
  if it is zero, every question does (all_unlink).
The proof: 4 link₀ times the form is (2 link₀ u + mix v)² - T v², and with link₀ = 0 the form is v (mix u + link₁ v). -/
open Lean.Grind
set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace Unlink
variable {F : Type} [Field F] [LE F] [LT F] [Std.LawfulOrderLT F] [Std.IsLinearOrder F] [OrderedRing F]
theorem sq_nn (x : F) : 0 ≤ x * x := by have := OrderedRing.sq_nonneg (a := x); grind
theorem mz (a b : F) (h : a * b = 0) : a = 0 ∨ b = 0 := by
  by_cases ha : a = 0
  · exact Or.inl ha
  · right
    have e : a⁻¹ * (a * b) = b := by rw [← Semiring.mul_assoc, Field.inv_mul_cancel ha, Semiring.one_mul]
    rw [← e, h, Semiring.mul_zero]
theorem four_ne : (4 : F) ≠ 0 := by
  have := OrderedRing.zero_lt_one (R := F)
  intro h
  have : (0 : F) < 4 := by grind
  grind
/-- The link left between sides 1 and 2 when side 3 asks along (u, v) (step 21; Obl.lean's and Three.lean's
link_after_asking): link₀ u² + mix u v + link₁ v² -/
def q (a m c u v : F) : F := a * u * u + m * u * v + c * v * v
/-- (u, v) lies along the direction d exactly when this is zero -/
def cross (u v d1 d2 : F) : F := u * d2 - v * d1
theorem four_a_q (a m c u v : F) : 4 * a * q a m c u v = (2 * a * u + m * v) * (2 * a * u + m * v) - (m * m - 4 * a * c) * (v * v) := by
  simp only [q]; grind
/-- **T < 0: no question of side 3 unlinks the other two** (none_unlinks), over any ordered field, so for real directions
too (Obl.lean's cannot_unlink is the same over whole numbers) -/
theorem none_unlinks (a m c u v : F) (hT : m * m - 4 * a * c < 0) (h : q a m c u v = 0) : u = 0 ∧ v = 0 := by
  have ha : a ≠ 0 := by intro e; subst e; have := sq_nn m; grind
  have k := four_a_q a m c u v
  rw [h, Semiring.mul_zero] at k
  have s1 := sq_nn (2 * a * u + m * v)
  have s2 := sq_nn v
  have p : 0 ≤ -(m * m - 4 * a * c) * (v * v) := OrderedRing.mul_nonneg (by grind) s2
  have e1 : (2 * a * u + m * v) * (2 * a * u + m * v) = 0 := by grind
  have e2 : -(m * m - 4 * a * c) * (v * v) = 0 := by grind
  have hv : v = 0 := by
    rcases mz _ _ e2 with e | e
    · exfalso; grind
    · rcases mz _ _ e with e | e <;> exact e
  subst hv
  have : 2 * a * u = 0 := by rcases mz _ _ e1 with e | e <;> grind
  rcases mz _ _ this with e | e
  · rcases mz _ _ e with e | e
    · exfalso; have := OrderedRing.zero_lt_one (R := F); grind
    · exact absurd e ha
  · exact ⟨e, rfl⟩
/-- **T > 0: exactly two directions unlink them** (two_unlink). With r > 0 the root of T, there are two directions d and e,
not along each other, and a question unlinks sides 1 and 2 exactly when it is along d or along e -/
theorem two_unlink (a m c r : F) (hr : r * r = m * m - 4 * a * c) (hr0 : 0 < r) :
    ∃ d1 d2 e1 e2 : F, cross d1 d2 e1 e2 ≠ 0 ∧
      ∀ u v, q a m c u v = 0 ↔ (cross u v d1 d2 = 0 ∨ cross u v e1 e2 = 0) := by
  by_cases ha : a = 0
  · subst ha
    have hm : m ≠ 0 := by intro e; subst e; have := OrderedRing.mul_pos hr0 hr0; grind
    refine ⟨1, 0, c, -m, by simp only [cross]; grind, fun u v => ?_⟩
    have k : q 0 m c u v = v * (m * u + c * v) := by simp only [q]; grind
    rw [k]; simp only [cross]
    constructor
    · intro h; rcases mz _ _ h with e | e
      · left; grind
      · right; grind
    · intro h; rcases h with e | e
      · have : v = 0 := by grind
        rw [this, Semiring.zero_mul]
      · have : m * u + c * v = 0 := by grind
        rw [this, Semiring.mul_zero]
  · refine ⟨m - r, -(2 * a), m + r, -(2 * a), ?_, fun u v => ?_⟩
    · simp only [cross]
      intro h
      have : 4 * a * r = 0 := by grind
      rcases mz _ _ this with e | e
      · rcases mz _ _ e with e | e
        · exact four_ne e
        · exact ha e
      · grind
    · have k : 4 * a * q a m c u v = (2 * a * u + (m - r) * v) * (2 * a * u + (m + r) * v) := by rw [four_a_q, ← hr]; grind
      simp only [cross]
      constructor
      · intro h
        rw [h, Semiring.mul_zero] at k
        rcases mz _ _ k.symm with e | e
        · left; grind
        · right; grind
      · intro h
        have : 4 * a * q a m c u v = 0 := by
          rw [k]; rcases h with e | e
          · have : 2 * a * u + (m - r) * v = 0 := by grind
            rw [this, Semiring.zero_mul]
          · have : 2 * a * u + (m + r) * v = 0 := by grind
            rw [this, Semiring.mul_zero]
        rcases mz _ _ this with e | e
        · rcases mz _ _ e with e | e
          · exact absurd e four_ne
          · exact absurd e ha
        · exact e
/-- **T = 0: exactly one direction unlinks them, or all do** (one_unlinks, all_unlink). If the link's form is not zero,
there is one direction d, not zero, and a question unlinks sides 1 and 2 exactly when it is along d -/
theorem one_unlinks (a m c : F) (hT : m * m - 4 * a * c = 0) (hn : ¬ (a = 0 ∧ m = 0 ∧ c = 0)) :
    ∃ d1 d2 : F, ¬ (d1 = 0 ∧ d2 = 0) ∧ ∀ u v, q a m c u v = 0 ↔ cross u v d1 d2 = 0 := by
  by_cases ha : a = 0
  · subst ha
    have hm : m = 0 := by
      have : m * m = 0 := by grind
      rcases mz _ _ this with e | e <;> exact e
    subst hm
    have hc : c ≠ 0 := fun e => hn ⟨rfl, rfl, e⟩
    refine ⟨1, 0, by intro h; have := OrderedRing.zero_lt_one (R := F); grind, fun u v => ?_⟩
    simp only [q, cross]
    constructor
    · intro h
      have : c * (v * v) = 0 := by grind
      rcases mz _ _ this with e | e
      · exact absurd e hc
      · rcases mz _ _ e with e | e <;> (rw [e]; grind)
    · intro h; have : v = 0 := by grind
      rw [this]; grind
  · refine ⟨m, -(2 * a), fun h => ?_, fun u v => ?_⟩
    · have : 2 * a = 0 := by grind
      rcases mz _ _ this with e | e
      · have := OrderedRing.zero_lt_one (R := F); grind
      · exact ha e
    · have k := four_a_q a m c u v
      rw [hT, Semiring.zero_mul] at k
      simp only [cross]
      constructor
      · intro h
        rw [h, Semiring.mul_zero] at k
        have : (2 * a * u + m * v) * (2 * a * u + m * v) = 0 := by grind
        rcases mz _ _ this with e | e <;> grind
      · intro h
        have e : 2 * a * u + m * v = 0 := by grind
        have : 4 * a * q a m c u v = 0 := by rw [k, e]; grind
        rcases mz _ _ this with e | e
        · rcases mz _ _ e with e | e
          · exact absurd e four_ne
          · exact absurd e ha
        · exact e
theorem all_unlink (u v : F) : q 0 0 0 u v = 0 := by simp only [q]; grind
end Unlink
#print axioms Unlink.none_unlinks
#print axioms Unlink.two_unlink
#print axioms Unlink.one_unlinks
#print axioms Unlink.all_unlink
