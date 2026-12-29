import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! Resolving the complement ambiguity by an attained disjoint test,
    and the exact defect increment on merging two records. -/
set_option autoImplicit false
namespace ObeliskFluctuation

def defect (x : ℝ) := 4*x*(1-x)

theorem signed (x : ℝ) : defect x = 1 - (1-2*x)^2 := by
  unfold defect
  ring

theorem split (x y : ℝ) (same : defect x = defect y) : x=y ∨ x+y=1 := by
  have z : (x-y)*(1-(x+y)) = 0 := by unfold defect at same; nlinarith
  rcases mul_eq_zero.mp z with a|a
  · left; linarith
  · right; linarith

theorem disjoint (x y z : ℝ) (same : defect x = defect y)
    (other : 0 < z) (apart : x+y+z ≤ 1) : x=y := by
  rcases split x y same with e|e
  · exact e
  · linarith

theorem packed {I : Type} (p : I → ℝ) (base : I) (anchors : I → Prop)
    (here : anchors base)
    (compare : ∀ i j, anchors i → anchors j → i ≠ j →
      ∃ k, p i + p j + p k ≤ 1)
    (outside : ∀ i, ¬ anchors i → ∃ j k, anchors j ∧ p i + p j + p k ≤ 1)
    (positive : ∀ i, 0 < p i)
    (agree : ∀ i j, defect (p i) = defect (p j)) : ∀ i, p i = p base := by
  have core (i : I) (hi : anchors i) : p i = p base := by
    by_cases e : i = base
    · rw [e]
    obtain ⟨k,h⟩ := compare i base hi here e
    exact disjoint _ _ _ (agree i base) (positive k) h
  intro i
  by_cases hi : anchors i
  · exact core i hi
  obtain ⟨j,k,hj,h⟩ := outside i hi
  exact (disjoint _ _ _ (agree i j) (positive k) h).trans (core j hj)

theorem merge (a b x y : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (a+b)*(1-((a*x+b*y)/(a+b))^2) - (a*(1-x^2)+b*(1-y^2)) =
      a*b/(a+b)*(x-y)^2 := by
  have h := add_pos ha hb
  field_simp
  ring

theorem reciprocal (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (a*b/(a+b))⁻¹ = a⁻¹+b⁻¹ := by
  have h := add_pos ha hb
  field_simp
  ring

#print axioms signed
#print axioms split
#print axioms disjoint
#print axioms packed
#print axioms merge
#print axioms reciprocal
end ObeliskFluctuation
