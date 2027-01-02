import Anchors
import Mathlib.Tactic.Group

namespace BlockContext
open Obelisk.Transfer.Anchors
variable {M : Type*} [Group M]

def Same (p x y : M) : Prop :=
  ∀ l r : M, K (l*x*r) p = 1 ↔ K (l*y*r) p = 1

/-- The coarsest record for testing final silence under arbitrary
    left and right contexts is the quotient by the normal core
    of the probe centralizer. -/
theorem criterion (p x y : M) :
    Same p x y ↔ ∀ l : M, Commute (l*(y*x⁻¹)*l⁻¹) p := by
  constructor
  · intro h l
    have e := h l (x⁻¹*l⁻¹)
    rw [show l*x*(x⁻¹*l⁻¹) = 1 by group,
        show l*y*(x⁻¹*l⁻¹) = l*(y*x⁻¹)*l⁻¹ by group,quiet,quiet] at e
    exact e.mp (Commute.one_left _)
  · intro h l r
    rw [quiet,quiet]
    constructor
    · intro c
      have k := (h l).mul_left c
      rwa [show l*(y*x⁻¹)*l⁻¹*(l*x*r) = l*y*r by group] at k
    · intro c
      have k := (h l).inv_left.mul_left c
      rwa [show (l*(y*x⁻¹)*l⁻¹)⁻¹*(l*y*r) = l*x*r by group] at k

theorem immediate (p x y : M) : K x p = K y p ↔ Commute (x⁻¹*y) p := by
  constructor
  · intro h
    have c := mul_right_cancel (show x*p*x⁻¹*p⁻¹ = y*p*y⁻¹*p⁻¹ from h)
    change x⁻¹*y*p = p*(x⁻¹*y)
    calc
      _ = x⁻¹*(y*p*y⁻¹)*y := by group
      _ = _ := by rw [← c]; group
  · intro h
    have e := h.eq
    unfold K
    calc
      _ = x*(p*(x⁻¹*y))*y⁻¹*p⁻¹ := by group
      _ = _ := by rw [← e]; group

#print axioms criterion
#print axioms immediate
end BlockContext
