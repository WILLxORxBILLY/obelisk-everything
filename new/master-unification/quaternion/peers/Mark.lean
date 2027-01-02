import Std

set_option autoImplicit false
namespace MarkIV

-- An anisotropic binary subspace cannot have three independent directions.
-- If a,b,c and their pair sums are odd, then a+b+c is even.
theorem triple {X : Type} (add : X → X → X) (q : X → Bool) (B : X → X → Bool)
    (polar : ∀ a b, q (add a b) = (q a ^^ q b ^^ B a b))
    (linear : ∀ a b c, B (add a b) c = (B a c ^^ B b c))
    (a b c : X) (ha : q a = true) (hb : q b = true) (hc : q c = true)
    (hab : q (add a b) = true) (hac : q (add a c) = true) (hbc : q (add b c) = true) :
    q (add (add a b) c) = false := by
  rw [polar, hab, hc, linear]
  rw [polar, ha, hc] at hac
  rw [polar, hb, hc] at hbc
  cases x : B a c <;> cases y : B b c <;> simp_all

-- A reversible single-step controller is unnecessary for the lower bound.
-- Merely computing every square as a function of the stored state suffices.
theorem sign_injective {X A M : Type} [DecidableEq X] (read : A → X → Bool)
    (separates : ∀ x y, x ≠ y → ∃ a, read a x ≠ read a y)
    (record : X → Bool → M) (step : A → M → M)
    (squares : ∀ a x s, step a (step a (record x s)) = record x (s ^^ read a x))
    (spin : ∀ x s t, record x s = record x t → s = t)
    (x y : X) (s t : Bool) (h : record x s = record y t) :
    x = y ∧ s = t := by
  by_cases he : x = y
  · subst y
    exact ⟨rfl,spin x s t h⟩
  · obtain ⟨a,ha⟩ := separates x y he
    have hu : record x (s ^^ read a x) = record y (t ^^ read a y) := by
      rw [← squares, ← squares, h]
    cases rx : read a x <;> cases ry : read a y <;> simp [rx,ry] at ha hu
    · have hf := spin y t (!t) (h.symm.trans hu)
      cases t <;> contradiction
    · have hf := spin x (!s) s (hu.trans h.symm)
      cases s <;> contradiction

#print axioms triple
#print axioms sign_injective
end MarkIV
