import Direct
open Other Direct
namespace Algebra
variable {I : Type} (B : I → I → Bool)

theorem same (h : faithful B) (x y : I) (neg : B x y = false) : B x = B y := by
  funext t
  by_contra n
  have e := h x y ⟨t,n⟩
  rw [neg] at e
  contradiction

theorem silent_iff (diag : ∀ x, B x x = false) (o : I) (z : ∀ t, B o t = false) :
    distinguish B = B ↔ ∀ x y, B x y = false := by
  rw [fixed_iff B diag]
  constructor
  · intro h x y
    rw [← same B h o x (z x)]
    exact z y
  · rintro h x y ⟨t,n⟩
    exact False.elim (n ((h x t).trans (h y t).symm))

-- Even one self-difference suffices. No vector structure or separation.
theorem self_difference (diag : ∀ x, B x x = false)
    (p o : I) (r : ∀ t, B o t = decide (B p t ≠ B p t)) :
    distinguish B = B ↔ ∀ x y, B x y = false :=
  silent_iff B diag o (fun t => by simp [r])

-- Represent just ONE positive pair's disagreement profile.
theorem three (sym : ∀ x y, B x y = B y x) (diag : ∀ x, B x x = false)
    (p q s : I) (pos : B p q = true)
    (r : ∀ t, B s t = decide (B p t ≠ B q t)) :
    (B p ≠ B q ∧ B p ≠ B s ∧ B q ≠ B s) ∧
    (distinguish B = B ↔ ∀ t, B t = B p ∨ B t = B q ∨ B t = B s) := by
  have sp : B s p = true := by rw [r,diag,sym q p,pos];rfl
  have sq : B s q = true := by rw [r,diag,pos];rfl
  have neq (x y : I) (e : B x y = true) : B x ≠ B y := by
    intro g
    rw [g,diag] at e
    contradiction
  have ps := (sym p s).trans sp
  have qs := (sym q s).trans sq
  refine ⟨⟨neq p q pos,neq p s ps,neq q s qs⟩,?_⟩
  rw [fixed_iff B diag]
  constructor
  · intro h t
    cases a : B p t
    · exact Or.inl (same B h t p ((sym t p).trans a))
    cases b : B q t
    · exact Or.inr (Or.inl (same B h t q ((sym t q).trans b)))
    exact Or.inr (Or.inr (same B h t s (by rw [sym t s,r,a,b];rfl)))
  · rintro all x y ⟨t,d⟩
    have link (u v : I) (e : B x = B u) (f : B y = B v) : B x y = B u v := by
      rw [e,sym u y,f,sym v u]
    have diff : B x ≠ B y := fun h => d (congrFun h t)
    have qp := (sym q p).trans pos
    rcases all x with a|a|a <;> rcases all y with b|b|b <;>
      first | exact False.elim (diff (a.trans b.symm)) |
        exact (link _ _ a b).trans pos | exact (link _ _ a b).trans qp |
        exact (link _ _ a b).trans ps | exact (link _ _ a b).trans sp |
        exact (link _ _ a b).trans qs | exact (link _ _ a b).trans sq
end Algebra
#print axioms Algebra.silent_iff
#print axioms Algebra.self_difference
#print axioms Algebra.three
