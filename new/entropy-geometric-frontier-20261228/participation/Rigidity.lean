import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith

/-! Local incidence identities suffice for uniqueness. Operators are
specified by their action on coordinates to avoid importing spectra. -/
set_option autoImplicit false
namespace LocalFrames
variable {P X : Type}
abbrev Rows (D : Type) := D → ℝ

/-- A fixed order-three total action, rank ten. On centered rows,
the common-neighbor relation is A² = 32I + 4A.
The residual of a common sum on all frames satisfies Af = -10f. -/
theorem fixed (A : Rows P → Rows P)
    (scale : ∀ g : Rows P, A (fun p => -10 * g p) = fun p => -10 * A g p)
    (f : Rows P) (h : A f = fun p => -10 * f p)
    (count : ∀ p, A (A f) p = 32 * f p + 4 * A f p) :
    ∀ p, f p = 0 := by
  intro p
  have eq := count p
  rw [h,scale,h] at eq
  linarith

/-- Full alternating comparison geometry, rank six. R takes sums
through a point, C is the point character matrix. -/
theorem full (A : Rows P → Rows P) (C : Rows X → Rows X)
    (R : Rows P → Rows X)
    (a : ∀ g : Rows P, A (fun p => -10 * g p) = fun p => -10 * A g p)
    (r : ∀ g : Rows P, R (fun p => -10 * g p) = fun x => -10 * R g x)
    (c : ∀ g : Rows X, C (fun x => -10 * g x) = fun x => -10 * C g x)
    (f : Rows P) (h : A f = fun p => -10 * f p)
    (incidence : C (R f) = R (A f))
    (orth : ∀ x, C (C (R f)) x = 64 * R f x)
    (count : (∀ x, R f x = 0) → ∀ p, A (A f) p = 8 * f p - 2 * A f p) :
    ∀ p, f p = 0 := by
  rw [h,r] at incidence
  have z : ∀ x, R f x = 0 := by
    intro x
    have eq := orth x
    rw [incidence,c,incidence] at eq
    linarith
  intro p
  have eq := count z p
  rw [h,a,h] at eq
  linarith

/-- An arbitrary larger frame. Freeze the exterior of any small
patch containing two specified members. Its common subtotal may
depend on the frozen exterior. No division by that subtotal. -/
theorem freeze (F : P → Prop) (w : P → ℝ) (m : ℝ)
    (localLaw : ∀ p q, F p → F q → ∃ (S : P → Prop) (s : ℝ),
      S p ∧ S q ∧ ∀ x, S x → w x = s)
    (normalize : ∀ z, (∀ p, F p → w p = z) → z = m) :
    ∀ p, F p → w p = m := by
  intro p hp
  apply normalize
  intro q hq
  obtain ⟨_,_,a,b,e⟩ := localLaw p q hp hq
  exact (e q b).trans (e p a).symm

#print axioms fixed
#print axioms full
#print axioms freeze
end LocalFrames
