import Mathlib
/-! # None, half or all; and a loop is a place. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
V = the profiles, B = the comparison, q = the charge (step 23): q (u + v) = q u + q v + B u v. Any number of charge planes. -/
open Finset
namespace Loops
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] [DecidableEq V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (q : V → ZMod 2)
theorem two (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
/-- **1. None, half or all.** L = a silent set with all its sums. Its places = its charged members. Any item e is other to none of the places, to all of them, or to exactly as many as it is silent to. -/
theorem none_half_all (polar : ∀ u v, q (u + v) = q u + q v + B u v) (L : Finset V) (add : ∀ u ∈ L, ∀ v ∈ L, u + v ∈ L) (silent : ∀ u ∈ L, ∀ v ∈ L, B u v = 0) (e : V) :
    (∀ p ∈ L.filter (q · = 1), B e p = 0) ∨ (∀ p ∈ L.filter (q · = 1), B e p = 1) ∨
    ((L.filter (q · = 1)).filter (B e · = 1)).card = ((L.filter (q · = 1)).filter (B e · = 0)).card := by
  by_cases h : ∃ d ∈ L, q d = 0 ∧ B e d = 1
  · right; right
    obtain ⟨d, dL, qd, ed⟩ := h
    have move : ∀ p ∈ L, q p = 1 → p + d ∈ L ∧ q (p + d) = 1 := fun p pL qp => ⟨add p pL d dL, by rw [polar, qp, qd, silent p pL d dL]; rfl⟩
    refine card_bij (fun p _ => p + d) ?_ ?_ ?_
    · intro p hp; simp only [mem_filter] at hp ⊢
      obtain ⟨⟨pL, qp⟩, ep⟩ := hp
      exact ⟨move p pL qp, by rw [map_add, ep, ed]; rfl⟩
    · intro a _ b _ hab; exact add_right_cancel hab
    · intro p hp; simp only [mem_filter] at hp
      obtain ⟨⟨pL, qp⟩, ep⟩ := hp
      refine ⟨p + d, ?_, by show p + d + d = p; rw [add_assoc, two, add_zero]⟩
      simp only [mem_filter]; exact ⟨move p pL qp, by rw [map_add, ep, ed]; rfl⟩
  · have h' : ∀ d ∈ L, q d = 0 → B e d = 0 := fun d dL qd => (bit (B e d)).resolve_right fun k => h ⟨d, dL, qd, k⟩
    have same : ∀ p ∈ L.filter (q · = 1), ∀ r ∈ L.filter (q · = 1), B e p = B e r := by
      intro p hp r hr; simp only [mem_filter] at hp hr
      have := h' (p + r) (add p hp.1 r hr.1) (by rw [polar, hp.2, hr.2, silent p hp.1 r hr.1]; rfl)
      rw [map_add] at this
      have t : ∀ x y : ZMod 2, x + y = 0 → x = y := by decide
      exact t _ _ this
    rcases (L.filter (q · = 1)).eq_empty_or_nonempty with k | ⟨p, hp⟩
    · left; intro p hp; rw [k] at hp; exact absurd hp (not_mem_empty p)
    · rcases bit (B e p) with k | k
      · left; intro r hr; rw [same r hr p hp, k]
      · right; left; intro r hr; rw [same r hr p hp, k]
omit [DecidableEq V] in
/-- **2. A loop is a place.** p 0 .. p 3 = four charged places, silent to each other, that add to nothing, and what is silent to all four is a sum of them.
e i k = the charged edge that joins i and k: other to those two places and silent to the rest. Edges that meet are silent to each other.
Then the three edges round the triangle 0 1 2 add up to the place opposite, p 3. -/
theorem loop_is_the_opposite_place (sym : ∀ u v, B u v = B v u) (self : ∀ u, B u u = 0) (polar : ∀ u v, q (u + v) = q u + q v + B u v)
    (p : Fin 4 → V) (qp : ∀ i, q (p i) = 1) (pp : ∀ i k, B (p i) (p k) = 0)
    (full : ∀ x, (∀ i, B x (p i) = 0) → q x = 1 → ∃ i, x = p i)
    (e01 e02 e03 e12 e13 e23 : V) (c01 : q e01 = 1) (c02 : q e02 = 1) (c03 : q e03 = 1) (c12 : q e12 = 1) (c13 : q e13 = 1) (c23 : q e23 = 1)
    (j01 : ∀ i, B e01 (p i) = if i = 0 ∨ i = 1 then 1 else 0) (j02 : ∀ i, B e02 (p i) = if i = 0 ∨ i = 2 then 1 else 0) (j03 : ∀ i, B e03 (p i) = if i = 0 ∨ i = 3 then 1 else 0)
    (j12 : ∀ i, B e12 (p i) = if i = 1 ∨ i = 2 then 1 else 0) (j13 : ∀ i, B e13 (p i) = if i = 1 ∨ i = 3 then 1 else 0) (j23 : ∀ i, B e23 (p i) = if i = 2 ∨ i = 3 then 1 else 0)
    (m1 : B e01 e02 = 0) (m2 : B e01 e03 = 0) (m3 : B e02 e03 = 0) (m4 : B e01 e12 = 0) (m5 : B e01 e13 = 0) (m6 : B e12 e13 = 0)
    (m7 : B e02 e12 = 0) (m8 : B e02 e23 = 0) (m9 : B e12 e23 = 0) (m11 : B e03 e23 = 0) (m12 : B e13 e23 = 0) :
    e01 + e02 + e12 = p 3 ∧ B e01 e23 = 1 ∧ B e02 e13 = 1 ∧ B e03 e12 = 1 := by
  have qt : ∀ a b c : V, q a = 1 → q b = 1 → q c = 1 → B a b = 0 → B a c = 0 → B b c = 0 → q (a + b + c) = 1 := by
    intro a b c ha hb hc h1 h2 h3; rw [polar, polar, map_add, LinearMap.add_apply, ha, hb, hc, h1, h2, h3]; decide
  obtain ⟨k, hk⟩ := full (e01 + e02 + e12) (by intro i; simp only [map_add, LinearMap.add_apply, j01, j02, j12]; fin_cases i <;> decide) (qt _ _ _ c01 c02 c12 m1 m4 m7)
  obtain ⟨m, hm⟩ := full (e12 + e13 + e23) (by intro i; simp only [map_add, LinearMap.add_apply, j12, j13, j23]; fin_cases i <;> decide) (qt _ _ _ c12 c13 c23 m6 m9 m12)
  obtain ⟨n, hn⟩ := full (e02 + e03 + e23) (by intro i; simp only [map_add, LinearMap.add_apply, j02, j03, j23]; fin_cases i <;> decide) (qt _ _ _ c02 c03 c23 m3 m8 m11)
  have s1 : B e01 e23 + B e02 e13 = 0 := by
    have := pp k m; rw [← hk, ← hm] at this
    simp only [map_add, LinearMap.add_apply, m4, m5, m7, m8, self, m6, m9] at this; simpa [add_comm] using this
  have s2 : B e01 e23 + B e03 e12 = 0 := by
    have := pp k n; rw [← hk, ← hn] at this
    simp only [map_add, LinearMap.add_apply, m1, m2, self, m3, m8, sym e12 e02, m7, sym e12 e03, m9] at this; simpa [add_comm] using this
  have a : B e23 (p k) = B e01 e23 := by rw [← hk, map_add, map_add, sym e23 e01, sym e23 e02, sym e23 e12, m8, m9, add_zero, add_zero]
  have b : B e13 (p k) = B e02 e13 := by rw [← hk, map_add, map_add, sym e13 e01, sym e13 e02, sym e13 e12, m5, m6, zero_add, add_zero]
  have c : B e03 (p k) = B e03 e12 := by rw [← hk, map_add, map_add, sym e03 e01, sym e03 e02, m2, m3, zero_add, zero_add]
  rw [j23] at a; rw [j13] at b; rw [j03] at c
  rw [← a, ← b] at s1; rw [← a, ← c] at s2
  have k3 : k = 3 := by
    revert s1 s2; fin_cases k <;> simp
  subst k3
  exact ⟨hk, by rw [← a]; rfl, by rw [← b]; rfl, by rw [← c]; rfl⟩
end Loops
#print axioms Loops.none_half_all
#print axioms Loops.loop_is_the_opposite_place
