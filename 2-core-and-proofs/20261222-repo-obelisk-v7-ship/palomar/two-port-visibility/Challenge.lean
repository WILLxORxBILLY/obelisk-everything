module

public import Mathlib.Analysis.InnerProductSpace.Spectrum
public import Mathlib.Analysis.Matrix.Order

/-!
# Finite visibility on the six-cycle

Two labels specify the two perfect matchings around the cycle. An observed word
is covered if its walk stays within some three consecutive vertices. The effect
sums K* K over uncovered words. Its kernel eventually equals the span of states
confined to individual arcs, uniformly over devices with site dimension d.
-/

@[expose] public section
noncomputable section

open Module LinearMap
namespace ConfinementClock
abbrev V := Fin 6
abbrev Op (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] := Module.End ℂ H
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
abbrev Space (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] := Submodule ℂ H
/-- Invariance under a linear operator. -/
def Keeps (f : Op H) (S : Space H) := ∀ x ∈ S, f x ∈ S
/-- Follow matching b from vertex i. -/
def step (i : V) (b : Bool) : V := if decide (i.val % 2 = 1) == b then i+1 else i+5
/-- The three vertices centred at c. -/
def arc (c i : V) : Prop := i = c ∨ i = step c false ∨ i = step c true
/-- The two endpoints of a matching edge. -/
def edge (i : V) (b : Bool) (j : V) : Prop := j = i ∨ j = step i b
/-- Vectors supported on a set of sites. -/
def room (P : V → Op H) (s : V → Prop) : Space H :=
  ⨅ i, ⨅ (_ : ¬ s i), ker (P i)

/-- Orthogonal site projections and a unitary split along the matchings.
Fairness excludes nonzero invariant subspaces confined to a single edge. -/
structure ClockDevice (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [FiniteDimensional ℂ H] (d : ℕ) where
  pos : 0 < d
  P : V → Op H
  T : Bool → Op H
  U : Op H
  uni : star U * U = 1
  split : ∀ b x, U x = T b x + T (!b) x
  sum : ∀ x, ∑ i, P i x = x
  orth : ∀ i j x, P i (P j x) = if i = j then P j x else 0
  herm : ∀ i, star (P i) = P i
  route : ∀ i b x, T b (P i x) = P (step i b) (T b x)
  size : ∀ i, finrank ℂ (range (P i)) = d
  fair : ∀ i b (S : Space H), S ≤ room P (edge i b) → Keeps U S → S = ⊥

namespace ClockDevice
variable {d : ℕ} (M : ClockDevice H d)
/-- States confined to s for all words up to the given length. -/
def safe (s : V → Prop) : ℕ → Space H
| 0 => room M.P s
| n+1 => room M.P s ⊓ ⨅ b, (safe s n).comap (M.T b)
/-- The arc test at its dimension bound. -/
def trap (c) := M.safe (arc c) (3*d)
/-- Span of the six confined subspaces. -/
def total := ⨆ c, M.trap c
/-- The path starting at i stays in the arc about c. -/
def walk (c i : V) : List Bool → Prop
| [] => arc c i
| b::w => arc c i ∧ walk c (step i b) w
/-- The path from the origin is contained in at least one arc. -/
def covered (w) := ∃ c, walk c 0 w
/-- Time-ordered product for a word. -/
def K : List Bool → Op H
| [] => 1
| b::w => K w * M.T b
open Classical in
/-- Length-n words failing the test. -/
def tests (n : ℕ) (good : List Bool → Prop) :=
  (Finset.univ : Finset (Fin n → Bool)).filter fun f => ¬ good (List.ofFn f)
/-- Sum of the positive effects of failed tests. -/
def effect (n : ℕ) (good : List Bool → Prop) : Op H :=
  ∑ f ∈ tests n good, star (M.K (List.ofFn f)) * M.K (List.ofFn f)
/-- A uniform bound valid at every later time. -/
def settles (d n : ℕ) : Prop :=
  ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
    (M : ClockDevice H d) (m : ℕ), n ≤ m → ker (M.effect m covered) = M.total
/-- Least uniform time. -/
noncomputable def horizon (d : ℕ) : ℕ := sInf {n | settles d n}
end ClockDevice

namespace Hexagon
abbrev Six := EuclideanSpace ℂ V

/-- One complex line at each of the six sites, routed clockwise. -/
def pin (i : V) : Op Six where
  toFun x := WithLp.toLp 2 fun j => if j = i then x j else 0
  map_add' x y := by
    ext j
    change (if j = i then x j + y j else 0) =
      (if j = i then x j else 0) + (if j = i then y j else 0); split <;> simp
  map_smul' a x := by
    ext j
    change (if j = i then a * x j else 0) =
      a * (if j = i then x j else 0); split <;> simp
/-- Cyclic shift by one site. -/
def roll : Op Six where
  toFun x := WithLp.toLp 2 fun j => x (j-1)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
end Hexagon
end ConfinementClock

open LinearMap ConfinementClock ConfinementClock.ClockDevice ConfinementClock.Hexagon
namespace TwoPort
variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [FiniteDimensional ℂ H]
variable {d : ℕ} (M : ClockDevice H d)

/-- Visibility at the universal cutoff. -/
theorem twoPortVisibility : ker (M.effect (2*d+1) covered) = M.total :=
  by sorry

/-- Persistence after the cutoff. -/
theorem visibilityAfter (n : ℕ) (h : 2*d+1 ≤ n) :
    ker (M.effect n covered) = M.total :=
  by sorry

/-- The infimum is attained and is at most twice the site dimension plus one. -/
theorem twoPortHorizon (d : ℕ) : settles d (horizon d) ∧ horizon d ≤ 2*d+1 :=
  by sorry

/-- The cyclic shift on six complex coordinates realizes site dimension one. -/
theorem clock_witness : ∃ M : ClockDevice Six 1, M.U = roll ∧ M.P = pin :=
  by sorry

end TwoPort
