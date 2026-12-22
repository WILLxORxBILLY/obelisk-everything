import Obelisk
open Obelisk.Readings.PortRecovery
open Obelisk.Readings.ClosureMemory
namespace ClosedPort

-- X is the actual joined central word, including both ends.
theorem central (p s t : Bool) :
    net [false,true,false,true] (p,s) (p,t) ↔ t = !s := by
  rw [central_sign]
  cases p <;> cases s <;> cases t <;> decide

-- x and y label a matrix element. s names a hidden exchange eigenspace.
def skew (s x y : Bool) : Bool := (x && y) ^^ (s && (x ^^ y))
def wire (a b s x y : Bool) :=
  (skew s x y ^^ (s && (a && x))) ^^ (s && (b && y))
theorem cancel (s x y : Bool) : wire true true s x y = (x && y) := by
  cases s <;> cases x <;> cases y <;> decide
theorem exact (a b : Bool) :
    (∀ s x y, wire a b s x y = (x && y)) ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> decide
-- Whole-return failure of the raw exchange on an arbitrary hidden carrier.
variable {H : Type}
def visible (r : Bool × H) := r.1
def echo (w : H → H) (r : Bool × H) := (r.1,w r.2)
theorem blind (w : H → H) (r : Bool × H) :
    visible (echo w r) = visible r := rfl
theorem doubled (w : H → H) (inv : ∀ h, w (w h) = h) (r : Bool × H) :
    echo w (echo w r) = r := by simp [echo,inv]
theorem collision :
    ¬ ∃ d : {b // ∃ v : Bool × Bool, visible v = b} → Bool,
       ∀ v : Bool × Bool, d ⟨visible v,v,rfl⟩ = v.2 := by
  rw [Obelisk.recovery_iff_constant_on_fibres visible (fun v : Bool × Bool => v.2)]
  intro h
  exact Bool.false_ne_true (h (false,false) (false,true) rfl)
-- A reversible hidden permutation need not preserve a basis label.
theorem rival (b t : Bool) : echo (!·) (b,t) ≠ (b,t) := by
  cases t <;> simp [echo]
-- Active transfer. In the operator specialization U and V multiply by
-- the two nonzero amplitudes. kerA follows by taking the adjoint of diag.
-- This argument does not require a dimension bound.
theorem forceBlock {K : Type} (A Ad C U V : K → K)
    (ui : ∀ x y, U x = U y → x = y) (vi : ∀ x y, V x = V y → x = y)
    (joint : ∀ x y, A x = A y → C x = C y → x = y)
    (kerA : ∀ x y, A x = A y → Ad x = Ad y)
    (comm : ∀ x, A (U x) = U (A x))
    (diag : ∀ x, A (Ad x) = U (A x))
    (transfer : ∀ x, C (Ad x) = V (C x)) : Ad = U := by
  have adInj : ∀ x y, Ad x = Ad y → x = y := by
    intro x y e
    apply joint
    · apply ui
      rw [← diag,← diag,e]
    · apply vi
      rw [← transfer,← transfer,e]
  funext x
  apply adInj
  apply kerA
  rw [diag,comm]
-- In rescaled coordinates A = I. The other two equations give B†=C
-- and C B†=I. The residual hidden transition is an involution.
theorem residual {K : Type} (Bd C : K → K) (cross : ∀ x, Bd x = C x)
    (active : ∀ x, C (Bd x) = x) : ∀ x, C (C x) = x := by
  intro x
  rw [← cross x,active]
theorem parityEdge (w : H → H) :
    (∀ a : Bool, ∀ h : H, (if a then w h else h) = h) ↔ ∀ h, w h = h := by
  constructor
  · intro hyp h
    exact hyp true h
  · intro hyp a h
    cases a <;> simp [hyp]
#print axioms ClosedPort.residual
#print axioms ClosedPort.parityEdge
#print axioms ClosedPort.central
#print axioms ClosedPort.cancel
#print axioms ClosedPort.exact
#print axioms ClosedPort.blind
#print axioms ClosedPort.doubled
#print axioms ClosedPort.collision
#print axioms ClosedPort.rival
#print axioms ClosedPort.forceBlock
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Readings.ClosureMemory.central_sign
end ClosedPort
