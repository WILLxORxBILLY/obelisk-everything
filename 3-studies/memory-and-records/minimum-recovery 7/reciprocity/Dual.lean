import Origin
import Span

/-!
Deleting one indispensable generator leaves a unique nonzero direction
orthogonal to the survivors. That direction can itself be reconstructed
from them. Distinguish the span inside the old algebra from its quotient
under agreement on every surviving test.
-/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W) {s : List W} {x u : W}

/-- A generating family separates profiles. -/
theorem spanning_sep (span : ∀ t, B.InSpan s t) {a b : W}
    (e : ∀ t ∈ s, B.test t a = B.test t b) : a = b := by
  apply B.sep
  intro t
  rw [B.sym a t, B.sym b t]
  apply span t (fun v => B.test v a = B.test v b) _ e
  · intro v w hv hw
    rw [B.law,B.law,hv,hw]
  · intro v h
    rw [h,h]

/-- Existence and uniqueness of the dual probe of a deleted generator. -/
theorem unique_dual (span : ∀ t, B.InSpan (x :: s) t) (essential : ¬ B.InSpan s x) :
    ∃ u, B.Silent s u ∧ B.test x u = true ∧
      ∀ v, B.Silent s v → B.test x v = true → v = u := by
  obtain ⟨v,hv,xv⟩ := B.witness_outside essential
  refine ⟨v,hv,xv,?_⟩
  intro w hw xw
  apply B.spanning_sep span
  intro t mt
  rcases List.mem_cons.mp mt with rfl | m
  · exact xw.trans xv.symm
  · exact (hw t m).trans (hv t m).symm

/-- All probes silent on the survivors are globally silent or the dual. -/
theorem silent_or_dual (span : ∀ t, B.InSpan (x :: s) t)
    (hu : B.Silent s u) (xu : B.test x u = true) (v : W) :
    B.Silent s v ↔ (∀ t, B.test t v = false) ∨ v = u := by
  constructor
  · intro hv
    cases e : B.test x v with
    | true =>
      right
      apply B.spanning_sep span
      intro t mt
      rcases List.mem_cons.mp mt with rfl | m
      · exact e.trans xu.symm
      · exact (hv t m).trans (hu t m).symm
    | false =>
      left
      intro t
      apply (B.double_perp _ t).mpr (span t) v
      intro a ma
      rcases List.mem_cons.mp ma with rfl | m
      · exact e
      · exact hv a m
  · rintro (hv | rfl)
    · exact fun t _ => hv t
    · exact hu

theorem survivor_span (span : ∀ t, B.InSpan (x :: s) t)
    (hu : B.Silent s u) (xu : B.test x u = true) (t : W) :
    B.InSpan s t ↔ B.test t u = false := by
  rw [← B.double_perp]
  constructor
  · exact fun h => h u hu
  · intro h v hv
    rcases (B.silent_or_dual span hu xu v).mp hv with off | rfl
    · exact off t
    · exact h

theorem dual_survives (span : ∀ t, B.InSpan (x :: s) t)
    (hu : B.Silent s u) (xu : B.test x u = true) : B.InSpan s u :=
  (B.survivor_span span hu xu u).mpr (B.diag u)

/-- Every restricted response has exactly two realizations in the original
algebra, differing by the dual. Both lie on the same side of the surviving
span. In particular the surviving span also collapses into pairs. -/
theorem survivor_pair (span : ∀ t, B.InSpan (x :: s) t)
    (hu : B.Silent s u) (xu : B.test x u = true) (a : W) :
    B.join a u ≠ a ∧
    (B.InSpan s (B.join a u) ↔ B.InSpan s a) ∧
    ∀ b, (∀ t ∈ s, B.test t b = B.test t a) ↔ b = a ∨ b = B.join a u := by
  have invert : B.test x (B.join a u) = !B.test x a := by
    rw [B.second,xu]
    cases B.test x a <;> rfl
  have agree (t : W) (m : t ∈ s) : B.test t (B.join a u) = B.test t a := by
    rw [B.second,hu t m]
    cases B.test t a <;> rfl
  refine ⟨?_,?_,?_⟩
  · intro eq
    rw [eq] at invert
    cases e : B.test x a <;> rw [e] at invert <;> contradiction
  · rw [B.survivor_span span hu xu, B.survivor_span span hu xu, B.law, B.diag]
    simp
  · intro b
    constructor
    · intro h
      by_cases same : B.test x b = B.test x a
      · left
        apply B.spanning_sep span
        intro t m
        rcases List.mem_cons.mp m with rfl | mt
        · exact same
        · exact h t mt
      · right
        apply B.spanning_sep span
        intro t m
        rcases List.mem_cons.mp m with rfl | mt
        · rw [invert]
          revert same
          cases B.test t b <;> cases B.test t a <;> decide
        · exact (h t mt).trans (agree t mt).symm
    · rintro (rfl | rfl)
      · exact fun _ _ => rfl
      · exact agree
end Response.Algebra
#print axioms Response.Algebra.spanning_sep
#print axioms Response.Algebra.unique_dual
#print axioms Response.Algebra.silent_or_dual
#print axioms Response.Algebra.survivor_span
#print axioms Response.Algebra.dual_survives
#print axioms Response.Algebra.survivor_pair
